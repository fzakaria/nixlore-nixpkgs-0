From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legends-of-equestria: disable nixpkgs-update
Date: Sun, 29 Nov 2026 23:27:27 +0000
Message-ID: <595290.patch.c4cc0d3108b2@nixpkgs.nixlore.dev>
In-Reply-To: <595290@nixpkgs.nixlore.dev>
References: <595290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595290/commits/c4cc0d3108b26d791782696718175e693207d833
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/le/legends-of-equestria/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 0b7562473a3c..4e0372bc0c12 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -166,6 +166,8 @@ stdenv.mkDerivation {
         runHook postInstall
       '';
 
+  # nixpkgs-update: no auto update
+  # meta.downloadPage is behind a Cloudflare challenge, so update.sh fails for the bot
   passthru.updateScript = ./update.sh;
 
   desktopItems = [
