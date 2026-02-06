From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/68] mov-cli: refactor
Date: Fri, 06 Feb 2026 21:30:08 +0000
Message-ID: <487760.patch.85af75cd7013@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/85af75cd7013f01c8f6fb66dbbfd253e1c25eda0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mo/mov-cli/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
index 4839d8af5071..6c7167681675 100644
--- a/pkgs/by-name/mo/mov-cli/package.nix
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -7,18 +7,15 @@
   python3,
 }:
 
-let
+python3.pkgs.buildPythonPackage (finalAttrs: {
   pname = "mov-cli";
   version = "4.4.19";
-in
-python3.pkgs.buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mov-cli";
     repo = "mov-cli";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-sNeScHmQYR4Avr5OEFpE90Qn7udBgi1Ox5elFSyKXrY=";
   };
 
@@ -68,4 +65,4 @@ python3.pkgs.buildPythonPackage {
     mainProgram = "mov-cli";
     maintainers = with lib.maintainers; [ baitinq ];
   };
-}
+})
