From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmtn: drop
Date: Sat, 22 Aug 2026 22:51:01 +0000
Message-ID: <555532.patch.0e5835b9ffba@nixpkgs.nixlore.dev>
In-Reply-To: <555532@nixpkgs.nixlore.dev>
References: <555532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555532/commits/0e5835b9ffbae343f32328718d01614b11f939ef
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No in-tree use anymore; unclear if anything but monotone itself has a world-readable monotone network server

Local checkouts or locally adapted and vendored versions of fetchmtn are probably better option for any plausible use now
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
index 878f2c0e8a87..b708d317caaa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -815,6 +815,7 @@ mapAliases {
   fedifetcher = throw "'fedifetcher' has been removed because there is now a similar native feature in Mastodon."; # Added 2025-12-08
   fennel = throw "'fennel' has been renamed to/replaced by 'luaPackages.fennel'"; # Converted to throw 2025-10-27
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
+  fetchmtn = throw "fetchmtn has been removed as it is not used in-tree and the only publically-readable Monotone network server might be now Monotone's source code itself (which is a bootstrapping problem). Use local checkouts or locally vendor/adapt a copy from an older Nixpkgs checkout."; # Added 2026-08-22
   fflogs = throw "fflogs has been removed because it stopped working on 2026-06-29 and was replaced by archon-lite"; # Added 2026-07-03
   FIL-plugins = throw "'FIL-plugins' has been renamed to/replaced by 'fil-plugins'"; # Converted to throw 2025-10-27
   filesender = throw "'filesender' has been removed because of its simplesamlphp dependency"; # Added 2025-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9f225cf86cf..42ff3fd26ea2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -469,8 +469,6 @@ with pkgs;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
-  fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or { });
-
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
   fetchpijul = callPackage ../build-support/fetchpijul { };
