From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] terminal-notifier: drop redundant bin directory creation
Date: Sun, 21 Jun 2026 10:41:22 +0000
Message-ID: <533878.patch.44b9081eac30@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/44b9081eac3017f73810685b3ce7de08ece71c52
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeWrapper already creates the wrapper's parent directory.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index d9d53ba8c3cd..c5c0cfc34d84 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -49,8 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{Applications,bin}
+    mkdir -p $out/Applications
     cp -r Products/Release/terminal-notifier.app $out/Applications/
+
     makeWrapper \
       $out/Applications/terminal-notifier.app/Contents/MacOS/terminal-notifier \
       $out/bin/terminal-notifier \
