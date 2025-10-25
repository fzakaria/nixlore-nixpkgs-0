From: "dotrosedotnet" <stuff@dottie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conky: add missing X11 dependencies (libXfixes, expat)
Date: Sat, 25 Oct 2025 01:51:58 +0000
Message-ID: <455421.patch.3fd4f673478a@nixpkgs.nixlore.dev>
In-Reply-To: <455421@nixpkgs.nixlore.dev>
References: <455421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455421/commits/3fd4f673478a6a05de2f54f26536ad6be7bba972
X-GitHub-Login: dotrosedotnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 7c6524367e1a..f8e39971851d 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -65,6 +65,7 @@
   extrasSupport ? true,
 
   versionCheckHook,
+  expat,
 }:
 
 assert docsSupport -> pandoc != null && python3 != null;
@@ -135,7 +136,9 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libX11
     xorg.libXext
     xorg.libXft
+    xorg.libXfixes
     xorg.libSM
+    expat
   ]
   ++ lib.optionals waylandSupport [
     pango
