From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Patches: Rename patches to patch document-worker instead of pdf-worker
Date: Fri, 21 Aug 2026 20:22:11 +0000
Message-ID: <555190.patch.74ddf8223309@nixpkgs.nixlore.dev>
In-Reply-To: <555190@nixpkgs.nixlore.dev>
References: <555190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555190/commits/74ddf822330999c502dad1b4bfbcc3ec151cea3e
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/avoid-git.patch      | 14 -----------
 pkgs/by-name/zo/zotero/js-build-fixes.patch | 28 ++++++++++-----------
 2 files changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/avoid-git.patch b/pkgs/by-name/zo/zotero/avoid-git.patch
index dda5290a3ab2..f075bbee3c05 100644
--- a/pkgs/by-name/zo/zotero/avoid-git.patch
+++ b/pkgs/by-name/zo/zotero/avoid-git.patch
@@ -12,20 +12,6 @@ index 1435730342..6eebb10c50 100644
  
  	if (!('note-editor' in signatures) || signatures['note-editor'].hash !== hash) {
  		const targetDir = path.join(__dirname, '..', 'build', 'resource', 'note-editor');
-diff --git a/js-build/pdf-worker.js b/js-build/pdf-worker.js
-index b820304f3a..6bbd0708c9 100644
---- a/js-build/pdf-worker.js
-+++ b/js-build/pdf-worker.js
-@@ -12,8 +12,7 @@ async function getPDFWorker(signatures) {
- 
- 	const modulePath = path.join(__dirname, '..', 'pdf-worker');
- 
--	const { stdout } = await exec('git rev-parse HEAD', { cwd: modulePath });
--	const hash = stdout.trim();
-+	const hash = '';
- 
- 	if (!('pdf-worker' in signatures) || signatures['pdf-worker'].hash !== hash) {
- 		const targetDir = path.join(__dirname, '..', 'build', 'chrome', 'content', 'zotero', 'xpcom', 'pdfWorker');
 diff --git a/js-build/reader.js b/js-build/reader.js
 index 67a02a3ad2..2127f680df 100644
 --- a/js-build/reader.js
diff --git a/pkgs/by-name/zo/zotero/js-build-fixes.patch b/pkgs/by-name/zo/zotero/js-build-fixes.patch
index e2cbc6e44178..833072a28296 100644
--- a/pkgs/by-name/zo/zotero/js-build-fixes.patch
+++ b/pkgs/by-name/zo/zotero/js-build-fixes.patch
@@ -12,20 +12,6 @@ index 1435730342..bfd552f863 100644
  			await fs.copy(path.join(modulePath, 'build', 'zotero'), targetDir);
  		}
  		signatures['note-editor'] = { hash };
-diff --git a/js-build/pdf-worker.js b/js-build/pdf-worker.js
-index b820304f3a..aafb6b1ef5 100644
---- a/js-build/pdf-worker.js
-+++ b/js-build/pdf-worker.js
-@@ -33,9 +33,6 @@ async function getPDFWorker(signatures) {
- 			);
- 		}
- 		catch (e) {
--			console.error(e);
--			await exec('npm ci', { cwd: modulePath });
--			await exec('npm run build', { cwd: modulePath });
- 			await fs.copy(path.join(modulePath, 'build', 'worker.js'), path.join(targetDir, 'worker.js'));
- 		}
- 		signatures['pdf-worker'] = { hash };
 diff --git a/js-build/reader.js b/js-build/reader.js
 index 12b5df6a92..20c3f20a57 100644
 --- a/js-build/reader.js
@@ -42,3 +28,17 @@ index 12b5df6a92..20c3f20a57 100644
  			if (!fs.pathExists(path.join(modulePath, 'build', 'zotero', 'pdf', 'build', 'pdf.mjs'))) {
  				throw new Error('pdf.js build failed to produce output');
  			}
+diff --git a/js-build/document-worker.js b/js-build/document-worker.js
+index 52f81d2d8..4d3febfcc 100644
+--- a/js-build/document-worker.js
++++ b/js-build/document-worker.js
+@@ -44,9 +44,6 @@ async function getDocumentWorker(signatures) {
+ 			}
+ 		}
+ 		catch (e) {
+-			console.error(e);
+-			await exec('npm ci', { cwd: modulePath });
+-			await exec('npm run build', { cwd: modulePath });
+ 			await fs.copy(path.join(modulePath, 'build'), targetDir);
+ 			let missingFiles = await getMissingFiles(targetDir);
+ 			if (missingFiles.length) {
