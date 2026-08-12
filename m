From: "Zev Isert" <dev@zevisert.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetryPlugins.poetry-plugin-migrate: 0.1.1 -> 0.2.0
Date: Wed, 12 Aug 2026 23:11:44 +0000
Message-ID: <552058.patch.de362aee17d7@nixpkgs.nixlore.dev>
In-Reply-To: <552058@nixpkgs.nixlore.dev>
References: <552058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552058/commits/de362aee17d797fb142e1af8e164356eaa0e36c3
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/poetry/plugins/poetry-plugin-migrate.nix    | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
index 9939eb145d4a..36b7d2be8b42 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   poetry-core,
   poetry,
-  pytest-mock,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "poetry-plugin-migrate";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zyf722";
     repo = "poetry-plugin-migrate";
-    tag = version;
-    hash = "sha256-78H4/vHp8W7h6v6OWUdx9pX4142YiNGUFZXHoxxXw1M=";
+    tag = finalAttrs.version;
+    hash = "sha256-/FT053iqd4AgX7hINrGQHrED/ZegDvNSm1P/FfjNHzU=";
   };
 
   build-system = [
@@ -30,15 +29,14 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "poetry_plugin_migrate" ];
 
   nativeCheckInputs = [
-    pytest-mock
     pytestCheckHook
   ];
 
   meta = {
     description = "Poetry plugin to migrate pyproject.toml from Poetry v1 to v2 (PEP-621 compliant)";
     homepage = "https://github.com/zyf722/poetry-plugin-migrate";
-    changelog = "https://github.com/zyf722/poetry-plugin-migrate/releases/tag/${src.tag}";
+    changelog = "https://github.com/zyf722/poetry-plugin-migrate/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zevisert ];
   };
-}
+})
