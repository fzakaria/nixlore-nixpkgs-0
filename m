From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] steam: fix Darwin steam-run evaluation
Date: Sat, 14 Mar 2026 20:40:27 +0000
Message-ID: <499915.patch.7bf43324b2d0@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/7bf43324b2d005eb95552364001138721d19b3c7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/darwin.nix | 3 ---
 pkgs/top-level/all-packages.nix  | 4 ++--
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
index 515e56de32fa..16baac412fca 100644
--- a/pkgs/by-name/st/steam/darwin.nix
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -28,8 +28,5 @@ stdenvNoCC.mkDerivation {
 
   passthru = {
     inherit (linuxSteam) buildRuntimeEnv;
-
-    run = throw "steam-run is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
-    run-free = throw "steam-run-free is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3cd19cd95f5..641cf7550a36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11350,8 +11350,8 @@ with pkgs;
   # get binaries without data built by Hydra
   simutrans_binaries = lowPrio simutrans.binaries;
 
-  steam-run = steam.run;
-  steam-run-free = steam.run-free;
+  steam-run = if stdenv.hostPlatform.isLinux then steam.run else null;
+  steam-run-free = if stdenv.hostPlatform.isLinux then steam.run-free else null;
 
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
