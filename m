From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.clr-loader: fix build
Date: Thu, 12 Nov 2026 21:38:55 +0000
Message-ID: <587386.patch.95762741fc2a@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/95762741fc2a1e7d7d5cda83bff8e86f798e39f6
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.2.10 -> 0.3.1 bump left two postPatch substitutions that no longer
match: upstream already targets net10.0 in example/example.csproj and moved
the test fixtures to tests/conftest.py. Drop them.

Also regenerate deps.json: netfx_loader now targets net461, so it needs
Microsoft.NETFramework.ReferenceAssemblies.net461 1.0.3 instead of net472.

Set passthru.skipBulkUpdate: the 0.3.1 bump came from
update-python-libraries, which only changes version and hash and so left
deps.json and postPatch stale.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../development/python-modules/clr-loader/default.nix | 11 +++++------
 pkgs/development/python-modules/clr-loader/deps.json  |  4 ++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 309daba94c0a..9ec47968a7ed 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -25,12 +25,7 @@ let
     echo '<Project><PropertyGroup><Version/></PropertyGroup></Project>' > \
       Directory.Build.props
 
-    substituteInPlace example/example.csproj \
-      --replace-fail 'net8.0;netstandard2.0' 'net10.0;netstandard2.0'
-
     substituteInPlace tests/test_common.py \
-      --replace-fail 'return build_example(tmp_path_factory, "net8.0")' \
-        'return build_example(tmp_path_factory, "net10.0")' \
       --replace-fail 'def test_coreclr_properties(example_netcore: Path):' \
         'def test_coreclr_properties(example_netcore: Path, example_netstandard: Path):'
   '';
@@ -96,7 +91,11 @@ buildPythonPackage {
       -p:Deterministic=true
   '';
 
-  passthru.fetch-deps = dotnet-build.fetch-deps;
+  passthru = {
+    inherit (dotnet-build) fetch-deps;
+    # update-python-libraries only bumps version and hash, leaving deps.json and postPatch stale
+    skipBulkUpdate = true;
+  };
 
   meta = {
     description = "Generic pure Python loader for .NET runtimes";
diff --git a/pkgs/development/python-modules/clr-loader/deps.json b/pkgs/development/python-modules/clr-loader/deps.json
index 1372ef815df3..e3090bdc44e9 100644
--- a/pkgs/development/python-modules/clr-loader/deps.json
+++ b/pkgs/development/python-modules/clr-loader/deps.json
@@ -20,9 +20,9 @@
     "hash": "sha256-oS7sUMzKBkLmhggqbI6eBqb1OPAipH0TDTaDaBixcwM="
   },
   {
-    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net472",
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net461",
     "version": "1.0.3",
-    "hash": "sha256-/6ClVwo5+RE5kWTQWB/93vmbXj37ql8iDlziKWm89Xw="
+    "hash": "sha256-vVIonl+4dlCQuxibOZoGR3o1DAhjAYpFW15dnkUpjMk="
   },
   {
     "pname": "NETStandard.Library",
