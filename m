From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel9k: drop
Date: Thu, 03 Sep 2026 07:00:09 +0000
Message-ID: <559407.patch.35a25e86d2fe@nixpkgs.nixlore.dev>
In-Reply-To: <559407@nixpkgs.nixlore.dev>
References: <559407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559407/commits/35a25e86d2fe0ecf6248c9764b47690aefd75c19
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/Powerlevel9k/powerlevel9k
---
 pkgs/by-name/zs/zsh-powerlevel9k/package.nix | 36 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/zs/zsh-powerlevel9k/package.nix

diff --git a/pkgs/by-name/zs/zsh-powerlevel9k/package.nix b/pkgs/by-name/zs/zsh-powerlevel9k/package.nix
deleted file mode 100644
index 160e39d2f44a..000000000000
--- a/pkgs/by-name/zs/zsh-powerlevel9k/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "powerlevel9k";
-  version = "2017-11-10";
-  src = fetchFromGitHub {
-    owner = "Powerlevel9k";
-    repo = "powerlevel9k";
-    rev = "87acc51acab3ed4fd33cda2386abed6f98c80720";
-    sha256 = "0v1dqg9hvycdkcvklg2njff97xwr8rah0nyldv4xm39r77f4yfvq";
-  };
-
-  strictDeps = true;
-  installPhase = ''
-    install -D powerlevel9k.zsh-theme --target-directory=$out/share/zsh/themes/powerlevel9k
-    install -D functions/* --target-directory=$out/share/zsh/themes/powerlevel9k/functions
-    ln -s $out/share/zsh/themes/powerlevel9k $out/share/zsh-powerlevel9k
-  '';
-
-  meta = {
-    description = "Beautiful theme for zsh";
-    longDescription = ''
-      To make use of this derivation, use
-      `programs.zsh.promptInit = "source ''${pkgs.zsh-powerlevel9k}/share/zsh-powerlevel9k/powerlevel9k.zsh-theme";`
-    '';
-    homepage = "https://github.com/Powerlevel9k/powerlevel9k";
-    license = lib.licenses.mit;
-
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.pierrechevalier83 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..4d1d10cfd4b9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3072,6 +3072,7 @@ mapAliases {
   zq = throw "zq has been replaced by zed"; # Converted to throw 2025-10-26
   zscroll = throw "zscroll has been removed due to lack of maintenance."; # Added 2026-05-29
   zsh-git-prompt = throw "zsh-git-prompt was removed as it is unmaintained upstream"; # Added 2025-08-28
+  zsh-powerlevel9k = throw "'zsh-powerlevel9k' has been removed because Powerlevel9k is archived and unmaintained; use 'zsh-powerlevel10k' instead."; # Added 2026-09-02
   zuki-themes = throw "'zuki-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   zulu23 = throw "Zulu OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-14
   zulu24 = throw "Zulu OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-11-14
