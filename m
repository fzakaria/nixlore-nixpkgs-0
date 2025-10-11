From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fetchRadiclePatch: init
Date: Sat, 11 Oct 2025 19:30:17 +0000
Message-ID: <451097.patch.714e4933f210@nixpkgs.nixlore.dev>
In-Reply-To: <451097@nixpkgs.nixlore.dev>
References: <451097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451097/commits/714e4933f210053e6070bee84a67d93b667a5e97
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2ec9234e8f7017ee4831ad010e9fd70118fa905)
---
 doc/build-helpers/fetchers.chapter.md         | 15 +++++++
 doc/redirects.json                            |  3 ++
 .../fetchradiclepatch/default.nix             | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 62 insertions(+)
 create mode 100644 pkgs/build-support/fetchradiclepatch/default.nix

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 6ff09e67e7e1..103f617d8cea 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -904,6 +904,21 @@ fetchFromRadicle {
 }
 ```
 
+## `fetchRadiclePatch` {#fetchradiclepatch}
+
+`fetchRadiclePatch` works very similarly to `fetchFromRadicle` with almost the same arguments
+expected. However, instead of a `rev` or `tag` argument, a `revision` argument is expected, which
+contains the full revision id of the Radicle patch to fetch.
+
+```nix
+fetchRadiclePatch {
+  seed = "rosa.radicle.xyz";
+  repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5"; # radicle-explorer
+  revision = "d97d872386c70607beda2fb3fc2e60449e0f4ce4"; # patch: d77e064
+  hash = "sha256-ttnNqj0lhlSP6BGzEhhUOejKkkPruM9yMwA5p9Di4bk=";
+}
+```
+
 ## `requireFile` {#requirefile}
 
 `requireFile` allows requesting files that cannot be fetched automatically, but whose content is known.
diff --git a/doc/redirects.json b/doc/redirects.json
index 5c8b5e2262ac..43f97a73ce34 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1594,6 +1594,9 @@
   "fetchfromradicle": [
     "index.html#fetchfromradicle"
   ],
+  "fetchradiclepatch": [
+    "index.html#fetchradiclepatch"
+  ],
   "requirefile": [
     "index.html#requirefile"
   ],
diff --git a/pkgs/build-support/fetchradiclepatch/default.nix b/pkgs/build-support/fetchradiclepatch/default.nix
new file mode 100644
index 000000000000..22f9ea6c4817
--- /dev/null
+++ b/pkgs/build-support/fetchradiclepatch/default.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromRadicle,
+  jq,
+  lib,
+}:
+
+lib.makeOverridable (
+  {
+    revision,
+    postFetch ? "",
+    nativeBuildInputs ? [ ],
+    ...
+  }@args:
+
+  assert lib.assertMsg (
+    !args ? rev && !args ? tag
+  ) "fetchRadiclePatch does not accept `rev` or `tag` arguments.";
+
+  fetchFromRadicle (
+    {
+      nativeBuildInputs = [ jq ] ++ nativeBuildInputs;
+      rev = revision;
+      leaveDotGit = true;
+      postFetch = ''
+        { read -r head; read -r base; } < <(jq -r '.oid, .base' $out/0)
+        git -C $out fetch --depth=1 "$url" "$base" "$head"
+        git -C $out diff "$base" "$head" > patch
+        rm -r $out
+        mv patch $out
+        ${postFetch}
+      '';
+    }
+    // removeAttrs args [
+      "revision"
+      "postFetch"
+      "nativeBuildInputs"
+      "leaveDotGit"
+    ]
+  )
+  // {
+    inherit revision;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78424b90ecca..4892888a05a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -730,6 +730,7 @@ with pkgs;
   fetchFromRepoOrCz = callPackage ../build-support/fetchrepoorcz { };
 
   fetchFromRadicle = callPackage ../build-support/fetchradicle { };
+  fetchRadiclePatch = callPackage ../build-support/fetchradiclepatch { };
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
