From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tela-icon-theme: don't check for broken symlinks
Date: Tue, 15 Jul 2025 22:01:48 +0000
Message-ID: <425592.patch.9fab7d37f525@nixpkgs.nixlore.dev>
In-Reply-To: <425592@nixpkgs.nixlore.dev>
References: <425592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425592/commits/9fab7d37f52565f327c995d155edee16a80c5110
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes an hour because there are 600k+ symlinks.
---
 pkgs/by-name/te/tela-icon-theme/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/tela-icon-theme/package.nix b/pkgs/by-name/te/tela-icon-theme/package.nix
index 315c1eb05897..149e88d07928 100644
--- a/pkgs/by-name/te/tela-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-icon-theme/package.nix
@@ -36,6 +36,7 @@ stdenvNoCC.mkDerivation rec {
   # These fixup steps are slow and unnecessary.
   dontPatchELF = true;
   dontRewriteSymlinks = true;
+  dontCheckForBrokenSymlinks = true;
 
   installPhase = ''
     runHook preInstall
