From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] libglycin: Correct dependencies
Date: Sun, 18 Jan 2026 17:57:23 +0000
Message-ID: <481377.patch.98302542994b@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/98302542994bbe0ecc14828a42277b1654ef1744
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fontconfig is propagated by cairo propagated by gtk4 but it is a direct dependency of libglycin. Similarly with glib.

Though the pkg-config `Requires` are overly broad – only glib is required by the headers. This should be addressed upstream.
---
 pkgs/by-name/li/libglycin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index d9aa9c5bb467..e585b4c3c916 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -12,8 +12,10 @@
   rustPlatform,
   vala,
   gi-docgen,
+  glib,
   gobject-introspection,
   glycin-loaders,
+  fontconfig,
   libseccomp,
   lcms2,
   gtk4,
@@ -68,12 +70,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    fontconfig
     libseccomp
     lcms2
     gtk4
   ];
 
   propagatedBuildInputs = [
+    glib
+    # TODO: these should not be required by .pc file
+    fontconfig
     libseccomp
     lcms2
   ];
