From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.crewai: skip failing tests
Date: Tue, 14 Oct 2025 07:20:40 +0000
Message-ID: <451895.patch.3fd681f80998@nixpkgs.nixlore.dev>
In-Reply-To: <451895@nixpkgs.nixlore.dev>
References: <451895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451895/commits/3fd681f8099884c8b66e1dbd40371b321cb923b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index da977e50c7cd..df91398c1121 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -108,6 +108,10 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # AssertionError - json-repair behaves differently since 0.52.0
+    "test_safe_repair_json_unrepairable"
+    "test_valid_action_parsing_with_curly_braces"
+
     # Tests parser
     "test_valid_action_parsing_with_special_characters"
 
