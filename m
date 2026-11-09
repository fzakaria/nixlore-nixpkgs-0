From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] substudy: fix build with system sqlite
Date: Mon, 09 Nov 2026 16:41:42 +0000
Message-ID: <585564.patch.19403f17b67e@nixpkgs.nixlore.dev>
In-Reply-To: <585564@nixpkgs.nixlore.dev>
References: <585564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585564/commits/19403f17b67ebb6ebcf030d3e55652b75baba12a
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/su/substudy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
index 62f88456c03b..fbcabccf532e 100644
--- a/pkgs/by-name/su/substudy/package.nix
+++ b/pkgs/by-name/su/substudy/package.nix
@@ -5,6 +5,7 @@
 
   ffmpeg,
   makeWrapper,
+  sqlite,
   writableTmpDirAsHomeHook,
 }:
 
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [ sqlite ];
+
   nativeCheckInputs = [
     ffmpeg
     writableTmpDirAsHomeHook
