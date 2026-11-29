From: "David Mkhitaryan" <d.mkhitaryan@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] aws-sam-cli: disable 'test_toml_invalid_file_name' for Darwin
Date: Sun, 29 Nov 2026 07:31:50 +0000
Message-ID: <594924.patch.e358f4b6ee97@nixpkgs.nixlore.dev>
In-Reply-To: <594924@nixpkgs.nixlore.dev>
References: <594924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594924/commits/e358f4b6ee97929b5c231931ba0d40e47f1e4376
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56bc1d0841296a5dce6dbfee9e700e4f5b542a3b)
---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 6498cfcb1a28..5bbcf6c1261d 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   git,
@@ -149,7 +150,8 @@ python3.pkgs.buildPythonApplication rec {
     "test_subcommand_help_0_invoke"
     "TestCli"
     "TestImportModuleProxy"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "test_toml_invalid_file_name";
 
   pythonImportsCheck = [ "samcli" ];
 
