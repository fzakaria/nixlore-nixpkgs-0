From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/mangowc: 0.10.7 -> 0.10.8
Date: Sun, 21 Dec 2025 18:16:30 +0000
Message-ID: <473045.patch.39bc29f05be9@nixpkgs.nixlore.dev>
In-Reply-To: <473045@nixpkgs.nixlore.dev>
References: <473045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473045/commits/39bc29f05be9a666daba3abb17197864071f4e11
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangowc/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
index 66da3212cad5..1ef445a62ed6 100644
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangowc";
-  version = "0.10.7";
+  version = "0.10.8";
 
   src = fetchFromGitHub {
     owner = "DreamMaoMao";
     repo = "mangowc";
     tag = finalAttrs.version;
-    hash = "sha256-WYDatin9vLiFWr7PU2n4JxoXEzyX/Wdu7w5RRFTnkoA=";
+    hash = "sha256-Vszn4Zp0pojvvKkyP7M7V5iqNRB0kUvwd9iez+KzOyM=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     xwayland
   ];
 
+  NIX_CFLAGS_COMPILE = [
+    "-USYSCONFDIR"
+    "-DSYSCONFDIR=\"${placeholder "out"}/etc\""
+  ];
+
   mesonFlags = [
     (lib.mesonEnable "xwayland" enableXWayland)
   ];
