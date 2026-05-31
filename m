From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages: fix gsp firmware installation in version 610 and later
Date: Sun, 31 May 2026 14:41:19 +0000
Message-ID: <526376.patch.65d6c89bac76@nixpkgs.nixlore.dev>
In-Reply-To: <526376@nixpkgs.nixlore.dev>
References: <526376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526376/commits/65d6c89bac763955b6f597504683bd73d7131161
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f70490cade423ec08d0973704cd569237d50528e)
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 8fa9b8b8fe8b..cf0a4fefd399 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -142,7 +142,7 @@ installPhase() {
 
     if [ -n "$firmware" ]; then
         # Install the GSP firmware
-        install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/gsp*.bin
+        install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/*.bin
     fi
 
     # All libs except GUI-only are installed now, so fixup them.
