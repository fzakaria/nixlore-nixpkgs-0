From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcamera: fix withTracing
Date: Sat, 31 Oct 2026 19:59:38 +0000
Message-ID: <581516.patch.7aef75e2ba9a@nixpkgs.nixlore.dev>
In-Reply-To: <581516@nixpkgs.nixlore.dev>
References: <581516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581516/commits/7aef75e2ba9a8964e79062544e6a337dd5826a0a
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcamera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index ccc88e65e3c5..9cb5d618cc07 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags =
     lib.mapAttrsToList lib.mesonEnable {
       v4l2 = true;
-      tracing = true;
+      tracing = withTracing;
       pycamera = true;
       qcam = withQcam;
       apps-output-dng = withQcam;
