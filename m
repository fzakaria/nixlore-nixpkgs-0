From: "Alexander Hernandez" <ahernandezjr0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimsort: 1.0.47 -> 1.0.73
Date: Tue, 03 Mar 2026 23:51:11 +0000
Message-ID: <496387.patch.1d2cd594f96f@nixpkgs.nixlore.dev>
In-Reply-To: <496387@nixpkgs.nixlore.dev>
References: <496387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496387/commits/1d2cd594f96f2072416d216c42903359c18fd1ea
X-GitHub-Login: ahernandezjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix     | 10 +++++++---
 pkgs/by-name/ri/rimsort/steam-run.patch | 24 ++++++++++++------------
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 562cd797a68b..ef675ed6a5bc 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -16,13 +16,13 @@
 }:
 let
   pname = "rimsort";
-  version = "1.0.47";
+  version = "1.0.73";
 
   src = fetchFromGitHub {
     owner = "RimSort";
     repo = "RimSort";
     rev = "v${version}";
-    hash = "sha256-1wn3WIflrhH3IMBeGFwcHi0zOREakuk/5gqwPY720eA=";
+    hash = "sha256-xNmJ1XvnLTKhicVchzG9CQtRVoZjRkBEvfn/WWesDRU=";
     fetchSubmodules = true;
   };
 
@@ -111,10 +111,14 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   nativeCheckInputs = with python3Packages; [
+    aiohttp
+    pytest-asyncio
     pytestCheckHook
     pytest-cov-stub
+    pytest-mock
     pytest-qt
     pytest-xvfb
+    rapidfuzz
   ];
 
   doCheck = true;
@@ -126,7 +130,7 @@ stdenv.mkDerivation {
   '';
 
   disabledTestPaths = [
-    # requires network
+    # requires network (clones GitHub: Community-Rules-Database, Steam-Workshop-Database)
     "tests/models/metadata/test_metadata_factory.py"
   ];
 
diff --git a/pkgs/by-name/ri/rimsort/steam-run.patch b/pkgs/by-name/ri/rimsort/steam-run.patch
index 6d22eaf62064..ce7193a77983 100644
--- a/pkgs/by-name/ri/rimsort/steam-run.patch
+++ b/pkgs/by-name/ri/rimsort/steam-run.patch
@@ -2,17 +2,17 @@ diff --git a/app/utils/generic.py b/app/utils/generic.py
 index f23aa5c..9ff4a04 100644
 --- a/app/utils/generic.py
 +++ b/app/utils/generic.py
-@@ -260,6 +260,10 @@ def launch_game_process(game_install_path: Path, args: list[str]) -> None:
-                 + str(args)
-                 + "`"
-             )
-+
-+            args = [executable_path, *args]
-+            executable_path = "@steam-run@/bin/steam-run"
-+
-             pid, popen_args = launch_process(
-                 executable_path, args, str(game_install_path)
-             )
+@@ -299,7 +299,10 @@ def launch_game_process(game_install_path: Path, args: list[str]) -> None:
+     logger.info(
+         f"Launching the game with subprocess.Popen(): `{executable_path}` "
+         f"with env_vars: {list(env_vars.keys())}, wrappers: {wrapper_commands}, args: {game_args}"
+     )
++    if sys.platform == "linux":
++        game_args = [executable_path] + game_args
++        executable_path = "@steam-run@/bin/steam-run"
+     pid, popen_args = launch_process(
+         executable_path,
+         game_args,
 diff --git a/app/utils/steam/steamcmd/wrapper.py b/app/utils/steam/steamcmd/wrapper.py
 index 398e0fd..79bb162 100644
 --- a/app/utils/steam/steamcmd/wrapper.py
@@ -24,7 +24,7 @@ index 398e0fd..79bb162 100644
 -                self.steamcmd,
 -                [f'+runscript "{script_path}"'],
 +                "@steam-run@/bin/steam-run",
-+                [self.steamcmd,  f'+runscript "{script_path}"'],
++                [self.steamcmd, f'+runscript "{script_path}"'],
                  len(publishedfileids),
              )
          else:
