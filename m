From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toss: modernize
Date: Sun, 04 Oct 2026 03:56:35 +0000
Message-ID: <570045.patch.29f867bc6908@nixpkgs.nixlore.dev>
In-Reply-To: <570045@nixpkgs.nixlore.dev>
References: <570045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570045/commits/29f867bc6908c64b1f29e8f70371194c8dcdc202
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/to/toss/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/to/toss/package.nix b/pkgs/by-name/to/toss/package.nix
index cf7ebd8dfabd..4eda4acd57ab 100644
--- a/pkgs/by-name/to/toss/package.nix
+++ b/pkgs/by-name/to/toss/package.nix
@@ -4,21 +4,27 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "toss";
   version = "1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "zerotier";
     repo = "toss";
-    rev = version;
-    sha256 = "05ql0d8wbdhnmh3dw8ch5bi6clfb9h8v21lq2a74iy02slya2y0r";
+    tag = finalAttrs.version;
+    hash = "sha256-GXihPNUC+EiOEpgGsRFMy1Fm4iqQId4GrBa2xVEDFBc=";
   };
-  preInstall = "export DESTDIR=$out/bin";
-  meta =
 
-    src.meta // {
-      description = "Dead simple LAN file transfers from the command line";
-      license = lib.licenses.mit;
-      platforms = lib.platforms.unix;
-    };
-}
+  installFlags = [ "DESTDIR=$(out)/bin" ];
+
+  meta = {
+    description = "Dead simple LAN file transfers from the command line";
+    homepage = "https://github.com/zerotier/toss";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "toss";
+  };
+})
