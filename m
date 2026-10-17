From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] klaus: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:16 +0000
Message-ID: <575218.patch.01fbcf30cd21@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/01fbcf30cd2158888168ddc0820be41b62937fc9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klaus/package.nix | 1 +
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/kl/klaus/package.nix

diff --git a/pkgs/by-name/kl/klaus/package.nix b/pkgs/by-name/kl/klaus/package.nix
new file mode 100644
index 000000000000..9fb4df5c6408
--- /dev/null
+++ b/pkgs/by-name/kl/klaus/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.klaus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06548a5423e3..de6494d3eebc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1451,8 +1451,6 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  klaus = with python3Packages; toPythonApplication klaus;
-
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
 
   klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { flashDevice = "/dev/null"; };
