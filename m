From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: use explicit default values, remove override in all-packages.nix
Date: Wed, 28 Jan 2026 00:39:32 +0000
Message-ID: <484585.patch.47ab051dab18@nixpkgs.nixlore.dev>
In-Reply-To: <484585@nixpkgs.nixlore.dev>
References: <484585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484585/commits/47ab051dab18207b0913f66557bc89bc3b21425d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/package.nix | 2 +-
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 3de81b7191f8..62511cc4c77b 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -16,7 +16,7 @@
   libxkbcommon,
   makeDesktopItem,
   makeWrapper,
-  releaseType,
+  releaseType ? "alpha",
   stdenv,
   wayland,
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab11ab15070..66f8b1a9d3ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12103,8 +12103,6 @@ with pkgs;
     d2x-rebirth-full
     ;
 
-  factorio = callPackage ../by-name/fa/factorio/package.nix { releaseType = "alpha"; };
-
   factorio-experimental = factorio.override {
     releaseType = "alpha";
     experimental = true;
