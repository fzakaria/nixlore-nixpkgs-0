From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-whatsapp: use finalAttrs
Date: Fri, 20 Nov 2026 16:24:42 +0000
Message-ID: <590901.patch.96fc6e3fa1b8@nixpkgs.nixlore.dev>
In-Reply-To: <590901@nixpkgs.nixlore.dev>
References: <590901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590901/commits/96fc6e3fa1b8437bb37a959994b955e53c04fa10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 669a07c3e7fd6c3ca90b1c1b77193e8bc0ee38f9)
---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 9c1d4a8dec5d..86bc8d2fa1bb 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -12,7 +12,7 @@
   withGoolm ? false,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mautrix-whatsapp";
   version = "26.11";
   tag = "v0.2611.0";
@@ -20,7 +20,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "whatsapp";
-    inherit tag;
+    inherit (finalAttrs) tag;
     hash = "sha256-mu2ZnyPHf5ej+lsDnxfa+kYGoBWmV1Oju0E1yLerkI8=";
   };
 
@@ -33,7 +33,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "main.Tag=${tag}"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
   passthru.updateScript = nix-update-script { };
@@ -50,4 +50,4 @@ buildGoModule rec {
     ];
     mainProgram = "mautrix-whatsapp";
   };
-}
+})
