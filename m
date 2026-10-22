From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fcitx5-rose-pine: add update script
Date: Thu, 22 Oct 2026 13:19:10 +0000
Message-ID: <577368.patch.40ae26ee710e@nixpkgs.nixlore.dev>
In-Reply-To: <577368@nixpkgs.nixlore.dev>
References: <577368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577368/commits/40ae26ee710ee48fedf3aed52436285c7f14bf44
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
index 59a144858276..9d9310299357 100644
--- a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   lib,
+  unstableGitUpdater,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -24,6 +25,10 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
   meta = {
     description = "Fcitx5 themes based on Rosé Pine";
     homepage = "https://github.com/rose-pine/fcitx5";
