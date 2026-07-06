From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin-web: init at 1.13.0
Date: Mon, 06 Jul 2026 20:07:01 +0000
Message-ID: <539062.patch.93de10dc0d3b@nixpkgs.nixlore.dev>
In-Reply-To: <539062@nixpkgs.nixlore.dev>
References: <539062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539062/commits/93de10dc0d3b4ee080f1cdb70da6cc9bdf10883a
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 075a6b9b2a72..c17bd5727b2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11208,4 +11208,6 @@ with pkgs;
     enableWayland = false;
     enableX11 = true;
   };
+
+  feishin-web = feishin.override { webVersion = true; };
 }
