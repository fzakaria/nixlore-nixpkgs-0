From: "desmitry" <desmitry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viddy: use system sqlite
Date: Mon, 09 Nov 2026 11:32:26 +0000
Message-ID: <585402.patch.7971cbbdb3fe@nixpkgs.nixlore.dev>
In-Reply-To: <585402@nixpkgs.nixlore.dev>
References: <585402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585402/commits/7971cbbdb3fe3a8e8d3b30e14590af5f8584c527
X-GitHub-Login: desmitry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108 the cargo setup hook makes libsqlite3-sys link the system
library instead of the bundled copy, so the build failed with
"cannot find -lsqlite3".

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/vi/viddy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
index b27c75d4a0fe..80840edb8681 100644
--- a/pkgs/by-name/vi/viddy/package.nix
+++ b/pkgs/by-name/vi/viddy/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  sqlite,
   versionCheckHook,
 }:
 
@@ -18,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-P+TtxV2kuHeBHr8GQeJ0VWPkjimfcAtBUFt0z79ML6A=";
 
+  buildInputs = [ sqlite ];
+
   __structuredAttrs = true;
 
   env = {
