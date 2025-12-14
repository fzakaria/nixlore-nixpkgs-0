From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsh-fzf-history-search: add update script
Date: Sun, 14 Dec 2025 21:06:01 +0000
Message-ID: <470843.patch.4029d02817e4@nixpkgs.nixlore.dev>
In-Reply-To: <470843@nixpkgs.nixlore.dev>
References: <470843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470843/commits/4029d02817e47f6633ab6eb0025e9a1d39db0e9e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-fzf-history-search/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
index ae3b485254c8..edb3f70d14d6 100644
--- a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
+++ b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -27,6 +28,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     description = "Simple zsh plugin that replaces Ctrl+R with an fzf-driven select which includes date/times";
     homepage = "https://github.com/joshskidmore/zsh-fzf-history-search";
