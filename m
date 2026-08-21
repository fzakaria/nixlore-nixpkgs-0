From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] avoid-git.patch: Avoid git in document-worker.js as well
Date: Fri, 21 Aug 2026 20:22:14 +0000
Message-ID: <555190.patch.8b09689f465d@nixpkgs.nixlore.dev>
In-Reply-To: <555190@nixpkgs.nixlore.dev>
References: <555190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555190/commits/8b09689f465d5be026a566649624187da88c4402
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/avoid-git.patch | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/avoid-git.patch b/pkgs/by-name/zo/zotero/avoid-git.patch
index f075bbee3c05..82b60e387b0f 100644
--- a/pkgs/by-name/zo/zotero/avoid-git.patch
+++ b/pkgs/by-name/zo/zotero/avoid-git.patch
@@ -26,3 +26,17 @@ index 67a02a3ad2..2127f680df 100644
  	
  	if (!('reader' in signatures) || signatures['reader'].hash !== hash) {
  		const targetDir = path.join(__dirname, '..', 'build', 'resource', 'reader');
+diff --git a/js-build/document-worker.js b/js-build/document-worker.js
+index 52f81d2d8..8899b1644 100644
+--- a/js-build/document-worker.js
++++ b/js-build/document-worker.js
+@@ -16,8 +16,7 @@ async function getDocumentWorker(signatures) {
+ 	const modulePath = path.join(__dirname, '..', 'document-worker');
+ 	const targetDir = path.join(__dirname, '..', 'build', 'resource', 'document-worker');
+ 
+-	const { stdout } = await exec('git rev-parse HEAD', { cwd: modulePath });
+-	const hash = stdout.trim();
++	const hash = '';
+ 
+ 	if (!('document-worker' in signatures)
+ 			|| signatures['document-worker'].hash !== hash
