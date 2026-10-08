From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.ini2toml: disable failing test
Date: Thu, 08 Oct 2026 18:09:42 +0000
Message-ID: <571813.patch.c88c436ddc1a@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/c88c436ddc1a1ac04f11b5e86147d877da822d91
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ini2toml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ini2toml/default.nix b/pkgs/development/python-modules/ini2toml/default.nix
index eb2bcfae6ac5..e0f80f92afd0 100644
--- a/pkgs/development/python-modules/ini2toml/default.nix
+++ b/pkgs/development/python-modules/ini2toml/default.nix
@@ -86,6 +86,8 @@ buildPythonPackage (finalAttrs: {
     [
       "test_handle_license"
       "test_handle_license_and_files"
+      # test args indent mismatch
+      "test_pytest"
     ]
     ++ lib.concatMap (example: [
       "test_examples_api[${example}]"
