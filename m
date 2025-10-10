From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Fri, 10 Oct 2025 15:18:18 +0000
Message-ID: <444225.c3390725547@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3390725547
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we also need to put OVERRIDE_GIT_DESCRIBE into cmakeFlags in the python package
```diff
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 2fe0b879706f..47e3268185f3 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -93,9 +93,12 @@ buildPythonPackage rec {
     # default to disabled extension autoload/autoinstall
     CMAKE_DEFINE_DUCKDB_EXTENSION_AUTOLOAD_DEFAULT = "0";
     CMAKE_DEFINE_DUCKDB_EXTENSION_AUTOINSTALL_DEFAULT = "0";
-    OVERRIDE_GIT_DESCRIBE = "v${version}-0-g${duckdb.rev}";
   };

+  cmakeFlags = [
+    (lib.cmakeFeature "OVERRIDE_GIT_DESCRIBE" "v${version}-0-g${duckdb.rev}")
+  ];
+
   nativeCheckInputs = [
```

While testing out the python package from this update I see duckdb extensions are not being imported correctly, because it does not figure out its duckdb version. When running this I get

```
nixpkgs on  HEAD (240e671) via ❄️  impure (python3.13-duckdb-1.4.0) took 16m41s
❯ nix-shell -I nixpkgs=$PWD -p python3Packages.duckdb

nixpkgs on  HEAD (240e671) via ❄️  impure (shell)
❯ python -c "import duckdb ; print(duckdb.version())"
1.4.0 (with duckdb 0.0.1)
```
