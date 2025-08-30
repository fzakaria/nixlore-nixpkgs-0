From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] v4l2-relayd: remove with lib
Date: Sat, 30 Aug 2025 15:34:10 +0000
Message-ID: <438647.patch.f226058ee386@nixpkgs.nixlore.dev>
In-Reply-To: <438647@nixpkgs.nixlore.dev>
References: <438647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438647/commits/f226058ee38600733d1240392c2109bf2ef6c699
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l2-relayd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
index 3db282309fa8..b74a90c2e2a4 100644
--- a/pkgs/by-name/v4/v4l2-relayd/package.nix
+++ b/pkgs/by-name/v4/v4l2-relayd/package.nix
@@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "upstream/";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Streaming relay for v4l2loopback using GStreamer";
     mainProgram = "v4l2-relayd";
     homepage = "https://git.launchpad.net/v4l2-relayd";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ betaboon ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ betaboon ];
     platforms = [ "x86_64-linux" ];
   };
 })
