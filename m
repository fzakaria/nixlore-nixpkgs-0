From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mautrix-gmessages: use finalAttrs
Date: Fri, 27 Nov 2026 20:43:41 +0000
Message-ID: <594337.patch.5c29c8e00878@nixpkgs.nixlore.dev>
In-Reply-To: <594337@nixpkgs.nixlore.dev>
References: <594337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594337/commits/5c29c8e008788a1177b1e9b52f4136db29baeea3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a2562d74c1df490c898d2269da1e9882c3b6b1b)
---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index b92c793e61d0..f3dcc663d1e0 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -14,7 +14,7 @@
   withGoolm ? false,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mautrix-gmessages";
   version = "26.11";
   tag = "v0.2611.0";
@@ -22,7 +22,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "gmessages";
-    inherit tag;
+    inherit (finalAttrs) tag;
     hash = "sha256-Z7Hv8OkQ1qbOLvQ11Vp9ssDXMT/V9Gva+S4eoDh7NgE=";
   };
 
@@ -32,7 +32,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "main.Tag=${tag}"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
   buildInputs = lib.optional (!withGoolm) olm;
@@ -44,16 +44,16 @@ buildGoModule rec {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = mautrix-gmessages;
-      version = "v${version}";
+      version = "v${finalAttrs.version}";
     };
   };
 
   meta = {
     description = "Matrix-Google Messages puppeting bridge";
     homepage = "https://github.com/mautrix/gmessages";
-    changelog = "https://github.com/mautrix/gmessages/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/mautrix/gmessages/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ sumnerevans ];
     mainProgram = "mautrix-gmessages";
   };
-}
+})
