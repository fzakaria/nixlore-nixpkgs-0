From: "William Weiskopf" <william@weiskopf.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: fix src hash for re-tagged 1.5.0
Date: Fri, 02 Oct 2026 16:57:41 +0000
Message-ID: <569507.patch.4479c433c1ee@nixpkgs.nixlore.dev>
In-Reply-To: <569507@nixpkgs.nixlore.dev>
References: <569507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569507/commits/4479c433c1eebac8d6effcf15157c420cdb2d8fd
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream deleted the 1.5.0 tag and re-created it on a newer commit
(e9ddbd8 -> fada664) after #567710 had hashed it, which broke the
source fetch. Update the hash for the final 1.5.0 release:
https://github.com/rustdesk/rustdesk/releases/tag/1.5.0

Cargo.lock is identical in both commits, so cargoHash is unchanged.

See #569440 for details.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ru/rustdesk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index 5613c316a2f3..78f5129adaba 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-xuIUWxicsqCJoKRvIDy0YISCHK3qolf1nWS3XMAM3PM=";
+    hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
   };
 
   cargoHash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
