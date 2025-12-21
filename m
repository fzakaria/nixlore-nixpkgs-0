From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: 20251125 -> unstable-2025-12-18
Date: Sun, 21 Dec 2025 11:40:36 +0000
Message-ID: <472939.patch.dd7019291bbb@nixpkgs.nixlore.dev>
In-Reply-To: <472939@nixpkgs.nixlore.dev>
References: <472939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472939/commits/dd7019291bbb93ae72d38f2a864265134d5feaf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to pick up the AMDGPU hang fixes that are biting
more people than anticipated, with a new upstream tag
also taking longer to materialize than anticipated.

(cherry picked from commit 0f9b89d54c4187ea4cdb7962296921240f11128e)
---
 pkgs/by-name/li/linux-firmware/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index fcbde7a8795f..a95b8ada1e35 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -20,15 +20,15 @@ let
     fi
   '';
 in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "linux-firmware";
-  version = "20251125";
+  version = "20251125-unstable-2025-12-18";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
-    tag = version;
-    hash = "sha256-eNzCgVx6iPWbPccMM1TLBIsFKwiha9/gajmFtobj4SE=";
+    rev = "881c549a82203abd9a88870ba27f3e8ce754b2c4";
+    hash = "sha256-ziKzNbP8pqwFilzQb227FtVMqaUGDcbZ57tc9mAMSxs=";
   };
 
   postUnpack = ''
