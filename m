From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcord: use default Node.js version
Date: Sun, 01 Nov 2026 21:54:06 +0000
Message-ID: <581966.patch.e39cb1854f4f@nixpkgs.nixlore.dev>
In-Reply-To: <581966@nixpkgs.nixlore.dev>
References: <581966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581966/commits/e39cb1854f4fa586ae3949b2e7d20a8048b9612d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like Node 22 is not needed to run/build Webcord

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/we/webcord/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 3b233d4ae56b..be9931e8dd1c 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -8,11 +8,10 @@
   xdg-utils,
   electron_43,
   makeDesktopItem,
-  nodejs_22,
   darwin,
 }:
 
-buildNpmPackage.override { nodejs = nodejs_22; } rec {
+buildNpmPackage rec {
   pname = "webcord";
   version = "4.14.0";
 
