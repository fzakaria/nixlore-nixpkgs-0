From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock.npmConfigHook: don't print symlinks being canonicalised
Date: Fri, 18 Sep 2026 09:26:35 +0000
Message-ID: <564501.patch.bc6d1bf51464@nixpkgs.nixlore.dev>
In-Reply-To: <564501@nixpkgs.nixlore.dev>
References: <564501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564501/commits/bc6d1bf51464f7cbd4717c845bdf7b6792c1a713
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This logging is very verbose and not very useful, reducing the
signal-to-noise ratio of builds using npmConfigHook significantly.
---
 .../node/import-npm-lock/hooks/canonicalize-symlinks.js          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js b/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
index 81cd2593c5b2..c5f731b54910 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
+++ b/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
@@ -9,7 +9,6 @@ const path = require("path");
 // This script walks node_modules and canonicalizes symlinks.
 
 async function canonicalize(storePrefix, root) {
-  console.log(storePrefix, root)
   const entries = await fs.promises.readdir(root);
   const paths = entries.map((entry) => path.join(root, entry));
 
