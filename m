From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] zotero: Fix reader availability
Date: Fri, 23 Jan 2026 15:16:43 +0000
Message-ID: <483099.patch.3d8c36c7952a@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/3d8c36c7952ac411cc73f97d53296ae2d1a0e81b
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the js-build/reader.js etc. files also copied the files to another
folder. This was missing to make zotero fully functional.

Additionally, with `leaveDotGit` and by providing git as dependency, we
can avoid explicitly giving a git hash.
---
 pkgs/by-name/zo/zotero/git-revs.patch       | 27 --------------
 pkgs/by-name/zo/zotero/js-build-fixes.patch | 39 +++++++++++++++++++++
 pkgs/by-name/zo/zotero/package.nix          | 10 ++++--
 3 files changed, 47 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/zo/zotero/git-revs.patch
 create mode 100644 pkgs/by-name/zo/zotero/js-build-fixes.patch

diff --git a/pkgs/by-name/zo/zotero/git-revs.patch b/pkgs/by-name/zo/zotero/git-revs.patch
deleted file mode 100644
index da77a12c3526..000000000000
--- a/pkgs/by-name/zo/zotero/git-revs.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/app/scripts/dir_build b/app/scripts/dir_build
-index 493288ad47..213b6d45b0 100755
---- a/app/scripts/dir_build
-+++ b/app/scripts/dir_build
-@@ -86,7 +86,7 @@ fi
- 
- CHANNEL="source"
- 
--hash=$(git -C "$ROOT_DIR" rev-parse --short HEAD)
-+hash="8c8da79116b97a8221d4ab223c769ce3e0f26332"
- 
- build_dir=$(mktemp -d)
- cleanup() { rm -rf "$build_dir"; }
-diff --git a/js-build/build.js b/js-build/build.js
-index 6b39260812..910b715298 100644
---- a/js-build/build.js
-+++ b/js-build/build.js
-@@ -36,9 +36,6 @@ if (require.main === module) {
- 				...scssFiles.map(scf => getSass(scf, { ignore: ignoreMask }, signatures)),
- 				getSymlinks(symlinks, { nodir: true, ignore: ignoreMask }, signatures),
- 				getSymlinks(symlinkDirs, { ignore: ignoreMask }, signatures),
--				getReader(signatures),
--				getPDFWorker(signatures),
--				getZoteroNoteEditor(signatures)
- 			]);
- 
- 			await writeSignatures(signatures);
diff --git a/pkgs/by-name/zo/zotero/js-build-fixes.patch b/pkgs/by-name/zo/zotero/js-build-fixes.patch
new file mode 100644
index 000000000000..56798cb01edc
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/js-build-fixes.patch
@@ -0,0 +1,39 @@
+diff --git a/js-build/note-editor.js b/js-build/note-editor.js
+index 1435730342..c58af27eae 100644
+--- a/js-build/note-editor.js
++++ b/js-build/note-editor.js
+@@ -37,8 +37,6 @@ async function getZoteroNoteEditor(signatures) {
+ 		}
+ 		catch (e) {
+ 			console.error(e);
+-			await exec('npm ci', { cwd: modulePath });
+-			await exec('npm run build', { cwd: modulePath });
+ 			await fs.copy(path.join(modulePath, 'build', 'zotero'), targetDir);
+ 		}
+ 		signatures['note-editor'] = { hash };
+diff --git a/js-build/pdf-worker.js b/js-build/pdf-worker.js
+index b820304f3a..3053275dde 100644
+--- a/js-build/pdf-worker.js
++++ b/js-build/pdf-worker.js
+@@ -34,8 +34,6 @@ async function getPDFWorker(signatures) {
+ 		}
+ 		catch (e) {
+ 			console.error(e);
+-			await exec('npm ci', { cwd: modulePath });
+-			await exec('npm run build', { cwd: modulePath });
+ 			await fs.copy(path.join(modulePath, 'build', 'worker.js'), path.join(targetDir, 'worker.js'));
+ 		}
+ 		signatures['pdf-worker'] = { hash };
+diff --git a/js-build/reader.js b/js-build/reader.js
+index 67a02a3ad2..14834d80a2 100644
+--- a/js-build/reader.js
++++ b/js-build/reader.js
+@@ -37,8 +37,6 @@ async function getReader(signatures) {
+ 		}
+ 		catch (e) {
+ 			console.error(e);
+-			await exec('npm ci', { cwd: modulePath });
+-			await exec('npm run build', { cwd: modulePath });
+ 			await fs.copy(path.join(modulePath, 'build', 'zotero'), targetDir);
+ 		}
+ 		signatures['reader'] = { hash };
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 54bb6e4e67ad..eb58bf2591ad 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   nodejs_20,
+  git,
   perl,
   python3,
   zip,
@@ -28,8 +29,9 @@ let
     owner = "zotero";
     repo = "zotero";
     tag = version;
-    hash = "sha256-SG5fTsQgtVX8Pmla2W91sETSR1D7ThmnrdUQwycNsPA=";
+    hash = "sha256-vjGTlb4LM7wjOZqD/VsHXX59EA1f9a3LDz+Mgo4wHb0=";
     fetchSubmodules = true;
+    leaveDotGit = true;
   };
 
   pdf-js = buildNpmPackage {
@@ -134,6 +136,7 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-IVaT/O83kCGT7MGsTSblMKfVWeNBIpA9VJIWyikJrpk=";
 
   nativeBuildInputs = [
+    git
     perl
     python3
     zip
@@ -145,7 +148,7 @@ buildNpmPackage rec {
   ];
 
   patches = [
-    ./git-revs.patch
+    ./js-build-fixes.patch
     ./avoid-xulrunner-fetch.patch
     ./build-fixes.patch
   ];
@@ -153,12 +156,15 @@ buildNpmPackage rec {
   postPatch = ''
     rm -rf reader
     cp -r ${pdf-reader} reader
+    chmod -R u+w reader
 
     rm -rf pdf-worker
     cp -r ${pdf-worker} pdf-worker
+    chmod -R u+w pdf-worker
 
     rm -rf note-editor
     cp -r ${note-editor} note-editor
+    chmod -R u+w note-editor
 
     patchShebangs --build app/ test/
 
