From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flipr-api: drop
Date: Sun, 01 Nov 2026 19:36:36 +0000
Message-ID: <581897.patch.d79d8bca2f11@nixpkgs.nixlore.dev>
In-Reply-To: <581897@nixpkgs.nixlore.dev>
References: <581897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581897/commits/d79d8bca2f11193ff2378c0f2ff0d7c487d5f8d2
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/cnico/flipr-api) was
archived on 23 May 2026. A note was added noting that the company
providing the API was liquidated and it does not work anymore.
---
 .../python-modules/flipr-api/default.nix      | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flipr-api/default.nix

diff --git a/pkgs/development/python-modules/flipr-api/default.nix b/pkgs/development/python-modules/flipr-api/default.nix
deleted file mode 100644
index c1037c694362..000000000000
--- a/pkgs/development/python-modules/flipr-api/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  requests-mock,
-  pytest-asyncio,
-  pytestCheckHook,
-  python-dateutil,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "flipr-api";
-  version = "1.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cnico";
-    repo = "flipr-api";
-    tag = version;
-    hash = "sha256-/px8NuBwukAPMxdXvHdyfO/j/a9UatKbdrjDNuT0f4k=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    python-dateutil
-    requests
-  ];
-
-  nativeCheckInputs = [
-    requests-mock
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  env = {
-    # used in test_session
-    FLIPR_USERNAME = "foobar";
-    FLIPR_PASSWORD = "secret";
-  };
-
-  pythonImportsCheck = [ "flipr_api" ];
-
-  meta = {
-    description = "Python client for Flipr API";
-    mainProgram = "flipr-api";
-    homepage = "https://github.com/cnico/flipr-api";
-    changelog = "https://github.com/cnico/flipr-api/releases/tag/${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c5d876c2178e..fc2b65d0c978 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -285,6 +285,7 @@ mapAliases {
   flask_testing = throw "'flask_testing' has been renamed to/replaced by 'flask-testing'"; # Converted to throw 2025-10-29
   flask_wtf = throw "'flask_wtf' has been renamed to/replaced by 'flask-wtf'"; # Converted to throw 2025-10-29
   flaskbabel = throw "'flaskbabel' has been renamed to/replaced by 'flask-babel'"; # Converted to throw 2025-10-29
+  flipr-api = throw "'flipr-api' has been removed as the upstream repository is archived"; # Added 2026-11-01
   flowlogs_reader = throw "'flowlogs_reader' has been renamed to/replaced by 'flowlogs-reader'"; # Converted to throw 2025-10-29
   flufl_bounce = throw "'flufl_bounce' has been renamed to/replaced by 'flufl-bounce'"; # Converted to throw 2025-10-29
   flufl_i18n = throw "'flufl_i18n' has been renamed to/replaced by 'flufl-i18n'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee2f0aff8b7c..24561a49f886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6435,8 +6435,6 @@ self: super: with self; {
 
   flightradarapi = callPackage ../development/python-modules/flightradarapi { };
 
-  flipr-api = callPackage ../development/python-modules/flipr-api { };
-
   flit = callPackage ../development/python-modules/flit { };
 
   flit-core = callPackage ../development/python-modules/flit-core { };
