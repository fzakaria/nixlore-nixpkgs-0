From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] pkg-config-unwrapped: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:12 +0000
Message-ID: <447520.patch.fffbce27429b@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/fffbce27429b665d3eb632a838edf0efd9718388
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkg-config-unwrapped/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
index eace0aeab444..26b6b7a757f1 100644
--- a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
+++ b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   libiconv,
+  autoreconfHook,
   vanilla ? false,
 }:
 
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     ./gcc-15.patch
   ]
   ++ lib.optional (!vanilla) ./requires-private.patch
+  # this is done upstream in recent glib versions using meson
   ++ lib.optional stdenv.hostPlatform.isCygwin ./2.36.3-not-win32.patch;
 
   # These three tests fail due to a (desired) behavior change from our ./requires-private.patch
@@ -42,6 +44,12 @@ stdenv.mkDerivation rec {
       rm -f check/check-requires-private check/check-gtk check/missing
     '';
 
+  autoreconfFlags = lib.optional stdenv.hostPlatform.isCygwin "glib";
+
+  nativeBuildInputs =
+    # required for cygwin patch
+    lib.optional stdenv.hostPlatform.isCygwin autoreconfHook;
+
   buildInputs = [ libiconv ];
 
   configureFlags = [
