From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/68] pdfannots2json: refactor
Date: Fri, 06 Feb 2026 21:30:15 +0000
Message-ID: <487760.patch.b0d1250dae08@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/b0d1250dae08f7ba35b6b9250055ab8244be6128
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pd/pdfannots2json/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
index 8605de557418..fc9b17475943 100644
--- a/pkgs/by-name/pd/pdfannots2json/package.nix
+++ b/pkgs/by-name/pd/pdfannots2json/package.nix
@@ -4,17 +4,14 @@
   fetchFromGitHub,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "pdfannots2json";
   version = "1.0.16";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "mgmeyers";
     repo = "pdfannots2json";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qk4OSws/6SevN/Q0lsyxw+fZkm2uy1WwOYYL7CB7QUk=";
   };
 
@@ -27,4 +24,4 @@ buildGoModule {
     mainProgram = "pdfannots2json";
     maintainers = with lib.maintainers; [ _0nyr ];
   };
-}
+})
