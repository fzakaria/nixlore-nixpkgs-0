From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zotero: skip new failing unit test
Date: Wed, 26 Aug 2026 15:11:52 +0000
Message-ID: <556757.patch.4118d63e017f@nixpkgs.nixlore.dev>
In-Reply-To: <556757@nixpkgs.nixlore.dev>
References: <556757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556757/commits/4118d63e017feb54b48e7341e4b6f0ac5348f074
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As before, tests on symlinks fail, because they want to call `/bin/ln`
directly, which is not available with nix.
---
 pkgs/by-name/zo/zotero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index fbefa985739a..679a1cdd8a2b 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -223,6 +223,7 @@ buildNpmPackage (finalAttrs: {
       "should use BrowserRequest for 403 when enforcing file type" \
       "should use BrowserRequest for a JS redirect page" \
       "should throw error on broken symlink" \
+      "should convert the target of a symlinked database file" \
       "should mark every selected collection as current for a multiple-collection selection" \
     ; do
       sed -i -E "s|it(\([\"']$test.*[\"'])|it.skip\1|" test/tests/*.js
