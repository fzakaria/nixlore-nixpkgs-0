From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/test/pnpm: test pnpmConfigHook with multiple pnpmWorkspaces under __structuredAttrs
Date: Wed, 10 Jun 2026 21:59:47 +0000
Message-ID: <530524.patch.d2091012930a@nixpkgs.nixlore.dev>
In-Reply-To: <530524@nixpkgs.nixlore.dev>
References: <530524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530524/commits/d2091012930a05ad0aec80cf4b196d1e1fb48b09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8) <noreply@anthropic.com>
(cherry picked from commit b7367f5407c10ba25c903819efe53047b62e7e9a)
---
 pkgs/test/pnpm/default.nix                    |  3 +-
 pkgs/test/pnpm/pnpm-workspaces/default.nix    | 57 +++++++++++++++++++
 .../pnpm/pnpm-workspaces/src/package.json     |  5 ++
 .../src/packages/a-dep/package.json           |  4 ++
 .../src/packages/a/package.json               |  7 +++
 .../src/packages/b-dep/package.json           |  4 ++
 .../src/packages/b/package.json               |  7 +++
 .../pnpm/pnpm-workspaces/src/pnpm-lock.yaml   | 25 ++++++++
 .../pnpm-workspaces/src/pnpm-workspace.yaml   |  2 +
 9 files changed, 113 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/default.nix
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/package.json
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/packages/a-dep/package.json
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/packages/a/package.json
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/packages/b-dep/package.json
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/packages/b/package.json
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/pnpm-lock.yaml
 create mode 100644 pkgs/test/pnpm/pnpm-workspaces/src/pnpm-workspace.yaml

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 14c62ea820d3..27938a8a0405 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -1,7 +1,8 @@
-{ callPackage }:
+{ callPackage, lib }:
 {
   pnpm-empty-lockfile = callPackage ./pnpm-empty-lockfile { };
   pnpm-fixup-state-db = callPackage ./pnpm-fixup-state-db { };
+  pnpm-workspaces = lib.recurseIntoAttrs (callPackage ./pnpm-workspaces { });
   pnpm_11_v3 = callPackage ./pnpm_11_v3 { };
   pnpm_11_v4 = callPackage ./pnpm_11_v4 { };
 }
diff --git a/pkgs/test/pnpm/pnpm-workspaces/default.nix b/pkgs/test/pnpm/pnpm-workspaces/default.nix
new file mode 100644
index 000000000000..d856d03f6796
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/default.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  fetchPnpmDeps,
+  pnpm,
+  pnpmConfigHook,
+  testers,
+}:
+let
+  mkTest =
+    { structuredAttrs }:
+    stdenv.mkDerivation (finalAttrs: {
+      name = "pnpm-workspaces-${if structuredAttrs then "structured" else "legacy"}";
+
+      src = ./src;
+
+      pnpmDeps = testers.invalidateFetcherByDrvHash fetchPnpmDeps {
+        pname = "pnpm-workspaces";
+        inherit (finalAttrs) src pnpmWorkspaces;
+        inherit pnpm;
+        fetcherVersion = 4;
+        hash = "sha256-dIp6CNh1Kn4aqJWku1G/FUdn/u+epzhqlqwnAkB2uW0=";
+      };
+
+      pnpmWorkspaces = [
+        "@pnpm-workspaces-test/a"
+        "@pnpm-workspaces-test/b"
+      ];
+
+      __structuredAttrs = structuredAttrs;
+
+      nativeBuildInputs = [
+        pnpm
+        pnpmConfigHook
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        for package in a b; do
+          if [ -e "packages/$package/node_modules/@pnpm-workspaces-test/$package-dep" ]; then
+            echo "$package was installed (its dependency $package-dep is linked)"
+          else
+            echo "ERROR: $package was not installed"
+            exit 1
+          fi
+        done
+
+        touch $out
+
+        runHook postBuild
+      '';
+    });
+in
+{
+  legacy = mkTest { structuredAttrs = false; };
+  structured = mkTest { structuredAttrs = true; };
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/package.json b/pkgs/test/pnpm/pnpm-workspaces/src/package.json
new file mode 100644
index 000000000000..05343efc28e7
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/package.json
@@ -0,0 +1,5 @@
+{
+  "name": "pnpm-workspaces-test",
+  "version": "0.0.0",
+  "private": true
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/packages/a-dep/package.json b/pkgs/test/pnpm/pnpm-workspaces/src/packages/a-dep/package.json
new file mode 100644
index 000000000000..ce526ded8c2f
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/packages/a-dep/package.json
@@ -0,0 +1,4 @@
+{
+  "name": "@pnpm-workspaces-test/a-dep",
+  "version": "0.0.0"
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/packages/a/package.json b/pkgs/test/pnpm/pnpm-workspaces/src/packages/a/package.json
new file mode 100644
index 000000000000..680b1bf88179
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/packages/a/package.json
@@ -0,0 +1,7 @@
+{
+  "name": "@pnpm-workspaces-test/a",
+  "version": "0.0.0",
+  "dependencies": {
+    "@pnpm-workspaces-test/a-dep": "workspace:*"
+  }
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/packages/b-dep/package.json b/pkgs/test/pnpm/pnpm-workspaces/src/packages/b-dep/package.json
new file mode 100644
index 000000000000..16b1ce859578
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/packages/b-dep/package.json
@@ -0,0 +1,4 @@
+{
+  "name": "@pnpm-workspaces-test/b-dep",
+  "version": "0.0.0"
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/packages/b/package.json b/pkgs/test/pnpm/pnpm-workspaces/src/packages/b/package.json
new file mode 100644
index 000000000000..a1d6a578df37
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/packages/b/package.json
@@ -0,0 +1,7 @@
+{
+  "name": "@pnpm-workspaces-test/b",
+  "version": "0.0.0",
+  "dependencies": {
+    "@pnpm-workspaces-test/b-dep": "workspace:*"
+  }
+}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-lock.yaml b/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-lock.yaml
new file mode 100644
index 000000000000..c584ae73ee0c
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-lock.yaml
@@ -0,0 +1,25 @@
+lockfileVersion: '9.0'
+
+settings:
+  autoInstallPeers: true
+  excludeLinksFromLockfile: false
+
+importers:
+
+  .: {}
+
+  packages/a:
+    dependencies:
+      '@pnpm-workspaces-test/a-dep':
+        specifier: workspace:*
+        version: link:../a-dep
+
+  packages/a-dep: {}
+
+  packages/b:
+    dependencies:
+      '@pnpm-workspaces-test/b-dep':
+        specifier: workspace:*
+        version: link:../b-dep
+
+  packages/b-dep: {}
diff --git a/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-workspace.yaml b/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-workspace.yaml
new file mode 100644
index 000000000000..18ec407efca7
--- /dev/null
+++ b/pkgs/test/pnpm/pnpm-workspaces/src/pnpm-workspace.yaml
@@ -0,0 +1,2 @@
+packages:
+  - 'packages/*'
