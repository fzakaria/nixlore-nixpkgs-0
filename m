From: "blutch112" <vincent.lefebvre59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vivaldi: 8.1.4087.75 -> 8.2.4133.47
Date: Sun, 13 Sep 2026 14:05:21 +0000
Message-ID: <562895.patch.f37a8a8444f4@nixpkgs.nixlore.dev>
In-Reply-To: <562895@nixpkgs.nixlore.dev>
References: <562895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562895/commits/f37a8a8444f484cdc858a676cdba89b1223ba45a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libGLESv2.so no longer ships with the 8.2 release; remove it from the rpath patch list.

(cherry picked from commit 23744693264c5d981609e92317d816b568a03de5)
---
 pkgs/by-name/vi/vivaldi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index a88aa7b6b4fe..f4c1c09195fb 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -66,7 +66,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "8.1.4087.75";
+  version = "8.2.4133.47";
 
   suffix =
     {
@@ -79,8 +79,8 @@ stdenv.mkDerivation rec {
     url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
-        aarch64-linux = "sha256-MyGnFbWXjbD5TzHzlXyV1Qg17dx/MjjNWRDRieqksCw=";
-        x86_64-linux = "sha256-nLfNB2SB3Z7PQ0gRXbegQ0JD6RHie2EVdQkuNLLUiZw=";
+        aarch64-linux = "sha256-oyS7p7B8kxRPl0KxXuWQBgEhIPkP36vI6MNDRfkl7UY=";
+        x86_64-linux = "sha256-St7C8XxA1PIegF1JDUoPHV9Q/UBuemKzcRfLQqWKX24=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
@@ -173,7 +173,7 @@ stdenv.mkDerivation rec {
         opt/vivaldi/$f
     done
 
-    for f in libGLESv2.so libqt5_shim.so libqt6_shim.so; do
+    for f in libqt5_shim.so libqt6_shim.so; do
       patchelf --set-rpath "${libPath}" opt/vivaldi/$f
     done
   ''
