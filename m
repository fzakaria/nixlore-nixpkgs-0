From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] folo: add jsdom runtime dep
Date: Sat, 01 Aug 2026 14:42:10 +0000
Message-ID: <548101.patch.beb44000ca28@nixpkgs.nixlore.dev>
In-Reply-To: <548101@nixpkgs.nixlore.dev>
References: <548101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548101/commits/beb44000ca2886493a563498b0fcc345ae5ec329
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folo/package.nix         |  2 ++
 pkgs/by-name/fo/folo/runtime-jsdom.patch | 29 ++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fo/folo/runtime-jsdom.patch

diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index f0198a38898d..376f9828eb62 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
   # ast-kit from unplugin-ast).
   pnpmInstallFlags = [ "--shamefully-hoist" ];
 
+  patches = [ ./runtime-jsdom.patch ];
+
   postPatch = ''
     # pnpm 11 verifies node_modules before every `pnpm run` which conflicts
     # with --shamefully-hoist
diff --git a/pkgs/by-name/fo/folo/runtime-jsdom.patch b/pkgs/by-name/fo/folo/runtime-jsdom.patch
new file mode 100644
index 000000000000..7abf2e76305c
--- /dev/null
+++ b/pkgs/by-name/fo/folo/runtime-jsdom.patch
@@ -0,0 +1,29 @@
+diff --git a/package.json b/package.json
+index 35810cc..145d8aa 100644
+--- a/package.json
++++ b/package.json
+@@ -32,6 +32,9 @@
+     "test": "cross-env CI=1 pnpm --recursive run test",
+     "typecheck": "turbo typecheck"
+   },
++  "dependencies": {
++    "jsdom": "29.1.1"
++  },
+   "devDependencies": {
+     "@electron-toolkit/tsconfig": "2.0.0",
+     "@eslint/compat": "2.1.0",
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index 98165cf..3d07d0a 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -82,6 +82,10 @@ importers:
+ 
+   .:
++    dependencies:
++      jsdom:
++        specifier: 29.1.1
++        version: 29.1.1(@noble/hashes@2.0.1)
+     devDependencies:
+       '@electron-toolkit/tsconfig':
+         specifier: 2.0.0
+         version: 2.0.0(@types/node@26.1.1)
