From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchmtn: drop
Date: Sat, 25 Jul 2026 13:33:18 +0000
Message-ID: <545610.patch.b43d2959a950@nixpkgs.nixlore.dev>
In-Reply-To: <545610@nixpkgs.nixlore.dev>
References: <545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545610/commits/b43d2959a950155d997d37a479695e06c897ff5d
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchmtn/builder.sh  | 43 -------------------------
 pkgs/build-support/fetchmtn/default.nix | 40 -----------------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  2 --
 4 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/build-support/fetchmtn/builder.sh
 delete mode 100644 pkgs/build-support/fetchmtn/default.nix

diff --git a/pkgs/build-support/fetchmtn/builder.sh b/pkgs/build-support/fetchmtn/builder.sh
deleted file mode 100644
index cace650df841..000000000000
--- a/pkgs/build-support/fetchmtn/builder.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-set -x
-
-if ! [ -f "$cacheDB" ]; then
-    echo "Creating cache DB $cacheDB"
-    mtn --db "$cacheDB" db init
-fi
-
-echo "getting revision $selector";
-
-done=;
-for source in $dbs; do
-    if mtn pull --db "$cacheDB" "$source" "${branch}"; then
-        revision="$(mtn --db "$cacheDB" au toposort $(mtn --db "$cacheDB" au select "$selector") | tail -1)";
-        if [ -n "$revision" ]; then
-            if mtn --db "$cacheDB" au get_revision "$revision"; then
-                echo "found revision $revision"
-                done=1;
-            else
-                echo "revision $revision does not exist";
-            fi
-        else
-            echo "selector $selector does not match any revision";
-        fi
-    else
-        echo "pulling branch $branch wasn't successful";
-    fi;
-    if test -n "$done"; then
-        break;
-    fi;
-done;
-
-echo "checking out the revision $revision";
-
-if test -n "$done"; then
-    mtn checkout --db "$cacheDB" -r "$revision" "$out" -b "${branch}"
-else
-    echo "Needed revision still not found. Exiting";
-    exit 1;
-fi;
-
-echo "clearing _MTN in the output"
-
-rm -rf "$out/_MTN"
diff --git a/pkgs/build-support/fetchmtn/default.nix b/pkgs/build-support/fetchmtn/default.nix
deleted file mode 100644
index 1332bace3b12..000000000000
--- a/pkgs/build-support/fetchmtn/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-# You can specify some extra mirrors and a cache DB via options
-{
-  lib,
-  stdenvNoCC,
-  monotone,
-  defaultDBMirrors ? [ ],
-  cacheDB ? "./mtn-checkout.db",
-}:
-
-lib.fetchers.withNormalizedHash { } (
-  # dbs is a list of strings, each is an url for sync
-  # selector is mtn selector, like h:org.example.branch
-  {
-    name ? "mtn-checkout",
-    dbs ? [ ],
-    outputHash,
-    outputHashAlgo,
-    selector ? "h:" + branch,
-    branch,
-  }:
-
-  stdenvNoCC.mkDerivation {
-    builder = ./builder.sh;
-    nativeBuildInputs = [ monotone ];
-
-    inherit outputHash outputHashAlgo;
-    outputHashMode = "recursive";
-
-    dbs = defaultDBMirrors ++ dbs;
-    inherit
-      branch
-      cacheDB
-      name
-      selector
-      ;
-
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 505d9f3de0fa..abdb32036c7f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -788,6 +788,7 @@ mapAliases {
   fedifetcher = throw "'fedifetcher' has been removed because there is now a similar native feature in Mastodon."; # Added 2025-12-08
   fennel = throw "'fennel' has been renamed to/replaced by 'luaPackages.fennel'"; # Converted to throw 2025-10-27
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
+  fetchmtn = throw "fetchmtn has been removed as monotone was unmaintained upstream."; # Added 2026-07-25
   fflogs = throw "fflogs has been removed because it stopped working on 2026-06-29 and was replaced by archon-lite"; # Added 2026-07-03
   FIL-plugins = throw "'FIL-plugins' has been renamed to/replaced by 'fil-plugins'"; # Converted to throw 2025-10-27
   filesender = throw "'filesender' has been removed because of its simplesamlphp dependency"; # Added 2025-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52e2b978bf71..7fa977181f87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -462,8 +462,6 @@ with pkgs;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
-  fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or { });
-
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
   fetchpijul = callPackage ../build-support/fetchpijul { };
