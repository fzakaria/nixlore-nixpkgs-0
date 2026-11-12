From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelican-wings: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Thu, 12 Nov 2026 09:35:25 +0000
Message-ID: <587087.patch.fba166e8c70e@nixpkgs.nixlore.dev>
In-Reply-To: <587087@nixpkgs.nixlore.dev>
References: <587087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587087/commits/fba166e8c70e4a23fa2d8e7232041316a79302d0
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-wings/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
index b6ca91c053c1..0fcd3309bf17 100644
--- a/pkgs/by-name/pe/pelican-wings/package.nix
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pelican-wings";
-  version = "1.0.0-rc.1";
+  version = "1.0.0-rc.2";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "wings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TErlxIXSlmxPaEQLLqcHUm+Sum+pjI8hYve0CWpc6hc=";
+    hash = "sha256-BYrBL1zXygPLZKGfsLrrRDzIrTWvSn5F1Z3sVoTgGTA=";
   };
 
-  vendorHash = "sha256-2Hs1SfCsf5JYIIRC0VHlfVzRx2e+xrSotqrfbCqMogo=";
+  vendorHash = "sha256-mOba5VECZIj+u9Dw1nOdaxom/zV4PltEE4QpqbHDdTw=";
 
   env.CGO_ENABLED = "0";
 
@@ -48,6 +48,11 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  # Skip checks that try to set setuid, setgid, sticky, which are blocked by the nix sandbox.
+  checkFlags = [
+    "-skip=^TestFilesystem_ChmodAppliesSpecialBitsFromUnixMode$|^TestFilesystem_ChmodKeepsSetgidAndSticky$"
+  ];
+
   meta = {
     mainProgram = "wings";
     maintainers = with lib.maintainers; [
