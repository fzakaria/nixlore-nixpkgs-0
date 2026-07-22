From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profanity: fix Darwin build
Date: Wed, 22 Jul 2026 10:55:42 +0000
Message-ID: <544507.patch.86832dd7e0af@nixpkgs.nixlore.dev>
In-Reply-To: <544507@nixpkgs.nixlore.dev>
References: <544507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544507/commits/86832dd7e0af9fd22e5346a60a6a4288e316bc09
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/profanity/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/profanity/package.nix b/pkgs/by-name/pr/profanity/package.nix
index 7f4780fb80ff..8a32a834fe0c 100644
--- a/pkgs/by-name/pr/profanity/package.nix
+++ b/pkgs/by-name/pr/profanity/package.nix
@@ -41,6 +41,7 @@
   python3,
 
   traySupport ? config.profanity.traySupport or true,
+  terminal-notifier,
   gtk3,
   otrSupport ? true,
   libotr,
@@ -89,6 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     gdk-pixbuf
   ]
+  ++ lib.optionals (notifySupport && stdenv.hostPlatform.isDarwin) [
+    terminal-notifier
+  ]
   ++ lib.optionals omemoSupport [
     libsignal-protocol-c
     libgcrypt
