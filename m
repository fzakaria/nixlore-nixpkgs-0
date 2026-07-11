From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin-web: init at 1.13.0
Date: Sat, 11 Jul 2026 21:27:40 +0000
Message-ID: <540860.patch.219caa76f22d@nixpkgs.nixlore.dev>
In-Reply-To: <540860@nixpkgs.nixlore.dev>
References: <540860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540860/commits/219caa76f22d3a4a6a93a1937ff60d3c13c2ef11
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93de10dc0d3b4ee080f1cdb70da6cc9bdf10883a)
---
 pkgs/by-name/fe/feishin/package.nix | 2 ++
 pkgs/top-level/all-packages.nix     | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 242b0cfa105b..ba20d7cc33bd 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -34,6 +34,8 @@ buildNpmPackage {
 
   inherit src;
 
+  __structuredAttrs = true;
+
   npmConfigHook = pnpmConfigHook;
   npmBuildScript = if webVersion then "build:web" else "build";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b70b8212d637..c4086f2ee2f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11692,4 +11692,6 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  feishin-web = feishin.override { webVersion = true; };
 }
