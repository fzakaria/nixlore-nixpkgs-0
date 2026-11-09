From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snowflake-cli: drop tests disabled on Darwin
Date: Mon, 09 Nov 2026 23:10:16 +0000
Message-ID: <585769.patch.d609bd5029c8@nixpkgs.nixlore.dev>
In-Reply-To: <585769@nixpkgs.nixlore.dev>
References: <585769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585769/commits/d609bd5029c8350595fc58c0799a070fbdf1d5c5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember to use --option sandbox false as Hydra does
---
 pkgs/by-name/sn/snowflake-cli/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 7ca22c2c291a..d33841cd0ed9 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -90,15 +90,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # typer.exceptions.Abort
     "test_drop_application_cascade"
-  ]
-  # Looks like these tests do not work with the sandbox on Darwin
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_allow_comments_at_source_url"
-    "test_mixed_recursion"
-    "test_parse_source_invalid_url"
-    "test_parse_source_url"
-    "test_recursion_from_url"
-    "test_source_missing_url"
   ];
 
   disabledTestPaths = [
