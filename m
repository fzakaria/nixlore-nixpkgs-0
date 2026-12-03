From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: ignore pre-releases in updateScript
Date: Thu, 03 Dec 2026 19:43:20 +0000
Message-ID: <597187.patch.a5e0360263ad@nixpkgs.nixlore.dev>
In-Reply-To: <597187@nixpkgs.nixlore.dev>
References: <597187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597187/commits/a5e0360263ad6e536ca5a3065ebebe4cb20d9043
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wa/warzone2100/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 98a1d039783d..23f57e9fe75a 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -150,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater {
     url = "https://github.com/Warzone2100/warzone2100";
+    ignoredVersions = "(alpha|beta|rc)";
   };
 
   meta = {
