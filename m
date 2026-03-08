From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.supafunc: drop
Date: Sun, 08 Mar 2026 15:43:18 +0000
Message-ID: <497938.patch.d8ca29fbe560@nixpkgs.nixlore.dev>
In-Reply-To: <497938@nixpkgs.nixlore.dev>
References: <497938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497938/commits/d8ca29fbe560cd162b9b1edd23ea355b3d8dad20
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `supafunc` Python package was deprecated upstream and replaced by
`supabase_functions` in December 2024, and has been unmaintained since
August 2025 [1].

[1] https://pypi.org/project/supafunc/
---
 .../python-modules/supafunc/default.nix       | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/supafunc/default.nix

diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
deleted file mode 100644
index 8dfd5301fb06..000000000000
--- a/pkgs/development/python-modules/supafunc/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  httpx,
-  poetry-core,
-  strenum,
-}:
-
-buildPythonPackage rec {
-  pname = "supafunc";
-  version = "0.10.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ReTVAIVBZ8JhUVxD96NjMg4KkoEYGC/okyre/d7dtUU=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    strenum
-    httpx
-  ]
-  ++ httpx.optional-dependencies.http2;
-
-  # Tests are not in PyPI package and source is not tagged
-  doCheck = false;
-
-  pythonImportsCheck = [ "supafunc" ];
-
-  meta = {
-    description = "Library for Supabase Functions";
-    homepage = "https://github.com/supabase/functions-py";
-    changelog = "https://github.com/supabase/functions-py/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ siegema ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6f7ce6487bdc..b602dcd6d6cd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -529,6 +529,7 @@ mapAliases {
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
+  supafunc = throw "'supafunc' has been replaced by 'supabase-functions'"; # Added 2026-03-08
   supervise_api = throw "'supervise_api' has been renamed to/replaced by 'supervise-api'"; # Converted to throw 2025-10-29
   swh-perfecthash = throw "'swh-perfecthash' has been renamed to/replaced by 'swh-shard'"; # added 2025-11-13
   synologydsm-api = throw "'synologydsm-api' has been renamed to/replaced by 'py-synologydsm-api'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d347e75e268..d17aaddb0bfc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18630,8 +18630,6 @@ self: super: with self; {
 
   supabase-functions = callPackage ../development/python-modules/supabase-functions { };
 
-  supafunc = callPackage ../development/python-modules/supafunc { };
-
   super-collections = callPackage ../development/python-modules/super-collections { };
 
   superqt = callPackage ../development/python-modules/superqt { };
