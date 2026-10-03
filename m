From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: update to accept clr.localGpuTargets alongside clr.gpuTargets
Date: Sat, 03 Oct 2026 12:47:25 +0000
Message-ID: <569788.patch.8005b8868050@nixpkgs.nixlore.dev>
In-Reply-To: <569788@nixpkgs.nixlore.dev>
References: <569788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569788/commits/8005b88680507c3f7068baf628d576f2a520fd31
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 49f548adef2d..7712a11bf861 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -22,7 +22,9 @@
 
   rocmSupport ? config.rocmSupport,
   rocmPackages ? { },
-  rocmGpuTargets ? builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets,
+  rocmGpuTargets ? builtins.concatStringsSep ";" (
+    rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ]
+  ),
 
   vulkanSupport ? false,
   shaderc,
