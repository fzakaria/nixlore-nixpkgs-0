From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rimsort: 1.0.30 -> 1.0.47
Date: Wed, 01 Oct 2025 13:07:39 +0000
Message-ID: <447727.patch.8daac0819835@nixpkgs.nixlore.dev>
In-Reply-To: <447727@nixpkgs.nixlore.dev>
References: <447727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447727/commits/8daac0819835bd5e277c27abf8de561f17b5a2d4
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RimSort/RimSort/releases/tag/v1.0.47 etc.
---
 pkgs/by-name/ri/rimsort/package.nix     |  5 +++--
 pkgs/by-name/ri/rimsort/steam-run.patch | 24 ++++++++++++++----------
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 43e844b9560b..a010306b94eb 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -15,13 +15,13 @@
 }:
 let
   pname = "rimsort";
-  version = "1.0.30";
+  version = "1.0.47";
 
   src = fetchFromGitHub {
     owner = "RimSort";
     repo = "RimSort";
     rev = "v${version}";
-    hash = "sha256-f1wYoBC0EbkvYNJHkVuoMukJZMY7eNjCIzJra7/hpLs=";
+    hash = "sha256-1wn3WIflrhH3IMBeGFwcHi0zOREakuk/5gqwPY720eA=";
     fetchSubmodules = true;
   };
   steamworksSrc = fetchzip {
@@ -100,6 +100,7 @@ stdenv.mkDerivation {
       toposort
       watchdog
       xmltodict
+      zstandard
       steamworkspy
       ;
   };
diff --git a/pkgs/by-name/ri/rimsort/steam-run.patch b/pkgs/by-name/ri/rimsort/steam-run.patch
index 4969dacb75b6..6d22eaf62064 100644
--- a/pkgs/by-name/ri/rimsort/steam-run.patch
+++ b/pkgs/by-name/ri/rimsort/steam-run.patch
@@ -1,19 +1,23 @@
 diff --git a/app/utils/generic.py b/app/utils/generic.py
+index f23aa5c..9ff4a04 100644
 --- a/app/utils/generic.py
 +++ b/app/utils/generic.py
-@@ -255,7 +255,7 @@
-                 popen_args.extend(args)
-                 p = subprocess.Popen(popen_args)
-             else:
--                popen_args = [executable_path]
-+                popen_args = ["@steam-run@/bin/steam-run", executable_path]
-                 popen_args.extend(args)
- 
-                 if sys.platform == "win32":
+@@ -260,6 +260,10 @@ def launch_game_process(game_install_path: Path, args: list[str]) -> None:
+                 + str(args)
+                 + "`"
+             )
++
++            args = [executable_path, *args]
++            executable_path = "@steam-run@/bin/steam-run"
++
+             pid, popen_args = launch_process(
+                 executable_path, args, str(game_install_path)
+             )
 diff --git a/app/utils/steam/steamcmd/wrapper.py b/app/utils/steam/steamcmd/wrapper.py
+index 398e0fd..79bb162 100644
 --- a/app/utils/steam/steamcmd/wrapper.py
 +++ b/app/utils/steam/steamcmd/wrapper.py
-@@ -316,8 +316,8 @@
+@@ -317,8 +317,8 @@ class SteamcmdInterface:
                  script_output.write("\n".join(script))
              runner.message(f"Compiled & using script: {script_path}")
              runner.execute(
