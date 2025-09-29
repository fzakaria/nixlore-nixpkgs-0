From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai: 1.101.0 -> 2.6.0
Date: Mon, 29 Sep 2025 02:18:13 +0000
Message-ID: <447050.patch.229f87f627c3@nixpkgs.nixlore.dev>
In-Reply-To: <447050@nixpkgs.nixlore.dev>
References: <447050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447050/commits/229f87f627c3b6d7dda6f01218619aebc14627c7
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/v1.101.0...v2.6.0

Changelog: https://github.com/openai/openai-python/blob/v2.6.0/CHANGELOG.md
---
 pkgs/development/python-modules/openai/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index c127e68c1923..eb10831bfcde 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -51,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.101.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "openai-python";
     tag = "v${version}";
-    hash = "sha256-XCstUYM2jiq3PbNiRmLnguzQtvrGk0Ik5K0tk37bq2U=";
+    hash = "sha256-GD9+81r0vw4n5jdpJW72cmtfqfz7zGs01YuwiziC3h4=";
   };
 
   postPatch = ''substituteInPlace pyproject.toml --replace-fail "hatchling==1.26.3" "hatchling"'';
@@ -120,7 +120,9 @@ buildPythonPackage rec {
     "tests/api_resources"
     # E   TypeError: Unexpected type for 'content', <class 'inline_snapshot._external.external'>
     # This seems to be due to `inline-snapshot` being disabled when `pytest-xdist` is used.
+    "tests/lib/chat/test_completions.py"
     "tests/lib/chat/test_completions_streaming.py"
+    "tests/lib/responses/test_responses.py"
   ];
 
   meta = {
