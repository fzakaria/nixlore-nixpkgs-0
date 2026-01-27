From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cameradar: migrate to finalAttrs
Date: Tue, 27 Jan 2026 22:37:25 +0000
Message-ID: <484559.patch.779d4ec9b397@nixpkgs.nixlore.dev>
In-Reply-To: <484559@nixpkgs.nixlore.dev>
References: <484559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484559/commits/779d4ec9b39782902b3842d90c08bc279b067a21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cameradar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cameradar/package.nix b/pkgs/by-name/ca/cameradar/package.nix
index e1b94b374e19..f75fbd39f49c 100644
--- a/pkgs/by-name/ca/cameradar/package.nix
+++ b/pkgs/by-name/ca/cameradar/package.nix
@@ -6,14 +6,14 @@
   pkg-config,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "cameradar";
   version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "Ullaakut";
     repo = "cameradar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cWxclfu0ywmqKnBxsaWWz2sMFExC5Dcrf+rceAhIW2U=";
   };
 
@@ -28,8 +28,8 @@ buildGoModule rec {
   meta = {
     description = "RTSP stream access tool";
     homepage = "https://github.com/Ullaakut/cameradar";
-    changelog = "https://github.com/Ullaakut/cameradar/releases/tag/${src.tag}";
+    changelog = "https://github.com/Ullaakut/cameradar/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
