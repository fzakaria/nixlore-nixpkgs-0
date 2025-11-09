From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.taxi: disable failing tests
Date: Sun, 09 Nov 2025 07:54:16 +0000
Message-ID: <459995.patch.5ff1655c9ed8@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/5ff1655c9ed8fc42c42737a78b25fb9f11d7939a
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The `nixpkgs` update of `python3Packages.click` from 8.1.8 to 8.2.1 in
  PR 448189 has made these tests fail. The failures are occurring because
  of interactive inputs in the testing.
---
 pkgs/development/python-modules/taxi/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
index 6fd45eef85eb..2bc58cc9599e 100644
--- a/pkgs/development/python-modules/taxi/default.nix
+++ b/pkgs/development/python-modules/taxi/default.nix
@@ -35,6 +35,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "taxi" ];
 
+  # Broken by the update of `click` from version 8.1.8 -> 8.2.1 in
+  # https://github.com/NixOS/nixpkgs/pull/448189.
+  disabledTests = [
+    "test_ignore_date_error_week_day"
+    "test_ignore_date_error_previous_day"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/sephii/taxi/";
     description = "Timesheeting made easy";
