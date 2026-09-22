From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.acer-wmi-battery: restrict to x86 linux
Date: Tue, 22 Sep 2026 11:44:32 +0000
Message-ID: <565822.patch.c1c5771ccfb4@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822/commits/c1c5771ccfb45c8a02190720e1a1551257272e6e
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/acer-wmi-battery/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
index 471a9c3f0b4d..67c28f707b73 100644
--- a/pkgs/os-specific/linux/acer-wmi-battery/default.nix
+++ b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation {
     description = "Driver for the Acer WMI battery health control interface";
     homepage = "https://github.com/frederik-h/acer-wmi-battery";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     maintainers = with lib.maintainers; [ peterhoeg ];
   };
 }
