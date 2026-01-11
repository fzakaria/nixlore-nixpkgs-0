From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenspect: 1.0.3 -> 1.0.4
Date: Sun, 11 Jan 2026 02:24:21 +0000
Message-ID: <478904.patch.c33069229b57@nixpkgs.nixlore.dev>
In-Reply-To: <478904@nixpkgs.nixlore.dev>
References: <478904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478904/commits/c33069229b579e44f50ca5de04e29b9efaf5e822
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenspect/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lenspect/package.nix b/pkgs/by-name/le/lenspect/package.nix
index c8485df2d416..52fc50d92da3 100644
--- a/pkgs/by-name/le/lenspect/package.nix
+++ b/pkgs/by-name/le/lenspect/package.nix
@@ -2,10 +2,12 @@
   blueprint-compiler,
   desktop-file-utils,
   fetchFromGitHub,
+  glib-networking,
   gobject-introspection,
   lib,
   libadwaita,
   libsecret,
+  libsoup_3,
   meson,
   ninja,
   nix-update-script,
@@ -16,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "lenspect";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "vmkspv";
     repo = "lenspect";
     tag = "v${version}";
-    hash = "sha256-6CC7kTM+Ph/J+aKHCyBIGfKYQIU53t9J5+X4/sCwqJY=";
+    hash = "sha256-zYIDTFjT9izc4WFjs9fYDPDrQ8z16i2Bko5JW0tgCBk=";
   };
 
   nativeBuildInputs = [
@@ -37,8 +39,10 @@ python3Packages.buildPythonApplication rec {
   ];
 
   buildInputs = [
+    glib-networking
     libadwaita
     libsecret
+    libsoup_3
   ];
 
   dependencies = with python3Packages; [
