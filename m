From: "mahmoud" <moud.elsh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: remove substituteInPlace
Date: Sun, 25 Jan 2026 00:53:02 +0000
Message-ID: <483512.patch.6230a09d9c38@nixpkgs.nixlore.dev>
In-Reply-To: <483512@nixpkgs.nixlore.dev>
References: <483512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483512/commits/6230a09d9c38b28323407c0ae2ca5ffed744a05f
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 2cf5fa711c8b..4662114be833 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -32,11 +32,6 @@ python3Packages.buildPythonApplication {
   installPhase = ''
     runHook preInstall
 
-    substituteInPlace "lib/lichess_bot.py" \
-      --replace 'open("lib/versioning.yml")' \
-                'open("'$out'/share/lichess-bot/lib/versioning.yml")'
-
-
     mkdir -p "$out"/{bin,share/lichess-bot}
     cp -R . $out/share/lichess-bot
 
