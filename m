From: "Elias Graf" <elias@elias-graf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2026-03-13 -> 0-unstable-2026-08-15
Date: Tue, 18 Aug 2026 20:21:44 +0000
Message-ID: <554047.patch.6c6779ee8b45@nixpkgs.nixlore.dev>
In-Reply-To: <554047@nixpkgs.nixlore.dev>
References: <554047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554047/commits/6c6779ee8b45955804817adbc51f878a179b2d11
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on linux 7.2. The package fails to build due to the removal
of the strncpy function in the kernel. This issue was fixed upstream.
---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index b4d26d43aa7f..f34fb24c82ea 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2026-03-13";
+  version = "0-unstable-2026-08-15";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "cedda8bff09a4083e07414fb80fdc3901e7ab544";
-    hash = "sha256-+9gGpr004hKvvQeadTOwFe4gZvmx5bO1jWmlmt4NfSo=";
+    rev = "4864fd681346119cf17417f82934a8ce05d88ff6";
+    hash = "sha256-NFoJTDAsSzamZVrx7Tqojb2OBCC73MNc5xugvkonR7w=";
   };
 
   setSourceRoot = ''
