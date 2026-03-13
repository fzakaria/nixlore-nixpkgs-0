From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datamodel-code-generator: disable failing test
Date: Fri, 13 Mar 2026 16:02:41 +0000
Message-ID: <499597.patch.d93e2ce55b9d@nixpkgs.nixlore.dev>
In-Reply-To: <499597@nixpkgs.nixlore.dev>
References: <499597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499597/commits/d93e2ce55b9d4c9db282e56e7642fb04d22b3cf9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/15r10nk/inline-snapshot/issues/358
---
 .../python-modules/datamodel-code-generator/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 1db26a8fd023..c1ddaf0b3e06 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -88,6 +88,9 @@ buildPythonPackage rec {
   disabledTests = [
     # remote testing, name resolution failure.
     "test_openapi_parser_parse_remote_ref"
+    # Regression in inline-snapshot 0.32.0
+    # https://github.com/15r10nk/inline-snapshot/issues/358
+    "test_generate_returns_dict_for_multiple_modules"
   ];
 
   meta = {
