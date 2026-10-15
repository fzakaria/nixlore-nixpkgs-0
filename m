From: "vicgeentor" <github@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.acer-wmi-battery: fix build failure "pahole: command not found"
Date: Thu, 15 Oct 2026 15:16:04 +0000
Message-ID: <574499.patch.bdfc5c816903@nixpkgs.nixlore.dev>
In-Reply-To: <574499@nixpkgs.nixlore.dev>
References: <574499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574499/commits/bdfc5c816903c1c0fee055b290e66eb20117ecd6
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/acer-wmi-battery/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
index 12e9d6536dfc..d45a982fa61d 100644
--- a/pkgs/os-specific/linux/acer-wmi-battery/default.nix
+++ b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
+  pahole,
 }:
 
 let
@@ -21,6 +22,8 @@ stdenv.mkDerivation {
     hash = "sha256-mI6Ob9BmNfwqT3nndWf3jkz8f7tV10odkTnfApsNo+A=";
   };
 
+  nativeBuildInputs = [ pahole ];
+
   makeFlags = kernelModuleMakeFlags;
 
   postPatch = ''
