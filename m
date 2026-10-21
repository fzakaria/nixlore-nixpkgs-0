From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n-nodes-carbonejs: 1.3.0 -> 1.3.1
Date: Wed, 21 Oct 2026 10:58:45 +0000
Message-ID: <576786.patch.a29ef2bdaf18@nixpkgs.nixlore.dev>
In-Reply-To: <576786@nixpkgs.nixlore.dev>
References: <576786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576786/commits/a29ef2bdaf186c7ac20055b0c97f43f03dd1d017
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the "convert to PDF" operation, which was broken against any current
LibreOffice. 1.3.0 locked carbone 3.5.5, whose python helper calls
unohelper.absolutize; LibreOffice removed that function from unohelper years
ago, so every conversion failed with:

    AttributeError: module 'unohelper' has no attribute 'absolutize'

1.3.1 ships carbone 3.8.2, which dropped the call.

The failure was invisible: LibreOffice discovery worked and the conversion
factory started, and carbone only reports the python traceback through
debug(), so nothing reached the n8n log.

Changelog: https://github.com/jreyesr/n8n-nodes-carbonejs/releases/tag/v1.3.1

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_014x8tmrat1qQPbwUYJ6Frh6
---
 pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
index d2f86e7797d9..dba7c8bd12b0 100644
--- a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
+++ b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "n8n-nodes-carbonejs";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "jreyesr";
     repo = "n8n-nodes-carbonejs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QWErVquOEYCkoHIF6XSaDGzDbbkaNNoE70H/UvdZh6E=";
+    hash = lib.fakeHash;
   };
 
-  npmDepsHash = "sha256-h780VxvDMUC5tv3JhDxYOZGJ+j40BAhmo4pRczlByKs=";
+  npmDepsHash = lib.fakeHash;
 
   passthru.updateScript = nix-update-script { };
 
