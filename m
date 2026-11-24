From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsrip: 0.2.1 -> 0.3.0
Date: Tue, 24 Nov 2026 05:57:08 +0000
Message-ID: <592436.patch.0ec2df47cfd5@nixpkgs.nixlore.dev>
In-Reply-To: <592436@nixpkgs.nixlore.dev>
References: <592436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592436/commits/0ec2df47cfd5c2e3b6043414423aabf4b2b83a84
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsrip/package.nix | 32 ++++--------------------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
index 72ef39f5de5d..a8b46abe698c 100644
--- a/pkgs/by-name/pg/pgsrip/package.nix
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -6,42 +6,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pgsrip";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "pgsrip";
     tag = finalAttrs.version;
-    hash = "sha256-jFFPrjWacUSCgjheLblvwKhbTFOB4sHvN5tyAhSJxhY=";
+    hash = "sha256-tv5Fd6B9Fni7LEXmnZ0D14pfbOOlkO286N9848Xq80I=";
   };
 
-  # Before click 8.5.0 [1^], `ParamType` didn't have a `__class_getitem__` [2^],
-  # so `click.ParamType[Language, str]` would not be considered as a type hint
-  # and click fails at runtime with: `TypeError: type 'ParamType' is not subscriptable`.
-  #
-  # At the time of writing, click in Nixpkgs is at version 8.3.3, although
-  # there is an open PR to update it [3^].
-  #
-  # The easiest fix for now is to just disable these type hints until click is
-  # updated.
-  #
-  # [1^]: https://github.com/pallets/click/pull/3407
-  # [2^]: https://docs.python.org/3/reference/datamodel.html#the-purpose-of-class-getitem
-  # [3^]: https://github.com/NixOS/nixpkgs/pull/544890
-  postPatch = lib.optionalString (lib.versionOlder python3Packages.click.version "8.5.0") ''
-    substituteInPlace pgsrip/cli.py \
-      --replace-fail \
-        "click.ParamType[Language, str]" \
-        "click.ParamType" \
-      --replace-fail \
-        "click.ParamType[timedelta, str]" \
-        "click.ParamType" \
-      --replace-fail \
-        "click.ParamType[frozenset[int], str]" \
-        "click.ParamType"
-  '';
-
   build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
@@ -56,6 +30,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     trakit
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
   ];
