From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] intensity-normalization: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:15 +0000
Message-ID: <575218.patch.63244e1b0a37@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/63244e1b0a3793d570f3c1b457f546acc2704967
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intensity-normalization/package.nix | 1 +
 pkgs/top-level/all-packages.nix                     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/in/intensity-normalization/package.nix

diff --git a/pkgs/by-name/in/intensity-normalization/package.nix b/pkgs/by-name/in/intensity-normalization/package.nix
new file mode 100644
index 000000000000..d391b326c5f1
--- /dev/null
+++ b/pkgs/by-name/in/intensity-normalization/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.intensity-normalization
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54c82e498e9d..06548a5423e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1451,8 +1451,6 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
-
   klaus = with python3Packages; toPythonApplication klaus;
 
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
