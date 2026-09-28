From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdlib: add curl to updateScript runtimeInputs
Date: Mon, 28 Sep 2026 20:26:42 +0000
Message-ID: <568007.patch.4615891b33ae@nixpkgs.nixlore.dev>
In-Reply-To: <568007@nixpkgs.nixlore.dev>
References: <568007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568007/commits/4615891b33ae2eae8ad5d1cec6f47ae7b9872bdf
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script calls curl, which only worked when the host had it.

Claude-Session: https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/td/tdlib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
index 7dade0f02cc2..bc57a08329dc 100644
--- a/pkgs/by-name/td/tdlib/package.nix
+++ b/pkgs/by-name/td/tdlib/package.nix
@@ -9,6 +9,7 @@
   stdenv,
   writeShellApplication,
   common-updater-scripts,
+  curl,
   jq,
   buildPackages,
 
@@ -20,6 +21,7 @@ let
     name = "update-tdlib";
 
     runtimeInputs = [
+      curl
       jq
       common-updater-scripts
     ];
