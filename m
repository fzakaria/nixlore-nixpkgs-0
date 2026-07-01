From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urx: 0.9.0 -> 0.10.0
Date: Wed, 01 Jul 2026 19:49:40 +0000
Message-ID: <537556.patch.b773441fb9d9@nixpkgs.nixlore.dev>
In-Reply-To: <537556@nixpkgs.nixlore.dev>
References: <537556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537556/commits/b773441fb9d98932d9d5c51993f63c3d7cff088a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hahwul/urx/releases/tag/0.10.0
---
 pkgs/by-name/ur/urx/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urx/package.nix b/pkgs/by-name/ur/urx/package.nix
index 30bb239ca171..43237d509c27 100644
--- a/pkgs/by-name/ur/urx/package.nix
+++ b/pkgs/by-name/ur/urx/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "urx";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = "urx";
     tag = finalAttrs.version;
-    hash = "sha256-NSPEAA+tD1CdCjRj3myQB8bPdMhT7H76qAIIWx2z++I=";
+    hash = "sha256-mGFTCKsubT+gIUxdgRAhE69WtgMghkKII/73Auffrt4=";
   };
 
-  cargoHash = "sha256-nPm4ofmu03Rb12spjb+m36C6EauJIppgqTkX1oJF3uk=";
+  cargoHash = "sha256-PRP+iGH3fzfPOUQZAaIab7BSAUGZyxF1MX7tbfAIDks=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Tests require network access
     "--skip=providers"
     "--skip=network::client::tests"
+    "--skip=link_extractor::tests::test_client_is_built_once_and_reused"
+    "--skip=link_extractor::tests::test_reused_client_extracts_from_multiple_urls"
+    "--skip=status_checker::tests::test_client_is_built_once_and_reused"
+    "--skip=status_checker::tests::test_clones_share_one_client"
+    "--skip=status_checker::tests::test_reused_client_checks_multiple_urls"
   ];
 
   doInstallCheck = true;
