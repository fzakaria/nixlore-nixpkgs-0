From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] docker-compose: cleanup
Date: Sat, 07 Nov 2026 17:48:21 +0000
Message-ID: <584605.patch.6ed5abe4a0c9@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/6ed5abe4a0c975427f55fe16c654ad51ea83b5b7
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ca016a0f95b4a59a07d7a52c180ebf902da32be)
---
 .../applications/virtualization/docker/compose.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index c4920c840048..2b0f3d80176d 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -3,15 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "docker-compose";
   version = "5.5.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-EUPf76jj4Wc287zZNiDzSljAnwl8adSkUAz8JJaT1es=";
   };
 
@@ -24,9 +26,8 @@ buildGoModule rec {
   '';
 
   ldflags = [
-    "-X github.com/docker/compose/v5/internal.Version=${version}"
+    "-X github.com/docker/compose/v5/internal.Version=${finalAttrs.version}"
     "-s"
-    "-w"
   ];
 
   doCheck = false;
@@ -40,11 +41,14 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Docker CLI plugin to define and run multi-container applications with Docker";
     mainProgram = "docker-compose";
     homepage = "https://github.com/docker/compose";
+    changelog = "https://github.com/docker/compose/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ airone01 ];
   };
-}
+})
