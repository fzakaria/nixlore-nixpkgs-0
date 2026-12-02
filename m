From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.nvidiaPackages: install nvngx_update.exe for proton
Date: Wed, 02 Dec 2026 03:07:34 +0000
Message-ID: <596390.patch.4ec66c6c7074@nixpkgs.nixlore.dev>
In-Reply-To: <596390@nixpkgs.nixlore.dev>
References: <596390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596390/commits/4ec66c6c7074e15bd1e572880dd328a46b30633b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was introduced in NVIDIA 620 and Proton tries to copy it
since e3cff01dac902f94f865751e4ba3625808af2271.
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 65daf1afebb4..2190052308dd 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -103,11 +103,8 @@ installPhase() {
             fi
         fi
 
-        # Install libraries needed by Proton to support DLSS
-        for winelib in $(find . -name '*nvngx*.dll')
-        do
-            install -Dm644 -t $i/lib/nvidia/wine/ "$winelib"
-        done
+        # Install files needed by Proton to support DLSS
+        find . -name '*nvngx*' -type f -exec install -Dm644 -t $i/lib/nvidia/wine/ {} +
     done
 
 
