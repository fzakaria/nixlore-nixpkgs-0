From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu24: 24.0.1 -> 24.0.2
Date: Tue, 15 Jul 2025 23:34:35 +0000
Message-ID: <425621.patch.78c5476c267d@nixpkgs.nixlore.dev>
In-Reply-To: <425621@nixpkgs.nixlore.dev>
References: <425621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425621/commits/78c5476c267da288fed44103f34a98e9a4939632
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zulu24 to 24.0.2, currently the latest version seen
using the API at: https://api.azul.com/metadata/v1/zulu/packages
---
 pkgs/development/compilers/zulu/24.nix | 33 ++++++++++++--------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/zulu/24.nix b/pkgs/development/compilers/zulu/24.nix
index 530764d10742..2bedd55b0093 100644
--- a/pkgs/development/compilers/zulu/24.nix
+++ b/pkgs/development/compilers/zulu/24.nix
@@ -5,8 +5,9 @@
 }@args:
 
 let
-  # For 24 JDK FX is newer than regular JDK
-  zuluVersion = if enableJavaFX then "24.30.13" else "24.30.11";
+  # For 24 JDK FX can be different version than regular JDK
+  zuluVersion = if enableJavaFX then "24.32.13" else "24.32.13";
+  jdkVersion = "24.0.2";
 in
 callPackage ./common.nix (
   {
@@ -14,43 +15,39 @@ callPackage ./common.nix (
     # Note that the latest build may differ by platform
     dists = {
       x86_64-linux = {
-        inherit zuluVersion;
-        jdkVersion = "24.0.1";
+        inherit zuluVersion jdkVersion;
         hash =
           if enableJavaFX then
-            "sha256-jbpWNE+X5GJABQERq126ediyzGRQE9NZy9oMW/sPUa0="
+            "sha256-6ZCa348yFLoZ70iDjNkN17dl1IWe53HxKMGpMhFuEOE="
           else
-            "sha256-EvaVfDoqdNNtaSz+467rlJ8VtdgNrQi/DT7ZMNZthlk=";
+            "sha256-seZl5oZmHJlAFsOR6mFAvX9CEY+WatKIeYbi7W8RO/U=";
       };
 
       aarch64-linux = {
-        inherit zuluVersion;
-        jdkVersion = "24.0.1";
+        inherit zuluVersion jdkVersion;
         hash =
           if enableJavaFX then
-            "sha256-N9VOweloyX/2bFPH3L+Iw7nTkbiE7LvDNnTNM1b8Ghc="
+            "sha256-pVspe5R5INmEIJNiihDanOwleBklUp7Svj1NwzOe+ws="
           else
-            "sha256-4R5K5XTgpR9kq9WWE3SgvqVTq8CFvyb943zAiSsq3k0=";
+            "sha256-hV19g22QKWngOvNGh4dCaTOzLke6VjdsPCGQiVlyij0=";
       };
 
       x86_64-darwin = {
-        inherit zuluVersion;
-        jdkVersion = "24.0.1";
+        inherit zuluVersion jdkVersion;
         hash =
           if enableJavaFX then
-            "sha256-c6Gwj8ol2YLfo4sMeCMGfYQvtDz7029L0Yj1dqVQvsw="
+            "sha256-JXsx8GvjPEQO9ZN3p+CraSWeqc0KDIRBado+jz7l2ww="
           else
-            "sha256-VhGOiZaspXeVVLEp0MJZXxj/+ovGgmy+gRb2BZ9OuhY=";
+            "sha256-UHY+Oy6g98bVk5BTfd/Mx3OT5He9SnWUR0L+LZso3Lo=";
       };
 
       aarch64-darwin = {
-        inherit zuluVersion;
-        jdkVersion = "24.0.1";
+        inherit zuluVersion jdkVersion;
         hash =
           if enableJavaFX then
-            "sha256-Sac+DxNyGqsiStpc/wZYd2K7rvPEjo901kOYERYi+Sw="
+            "sha256-Z825S6qxHMm3kwHQnu15dihguDOrxlM1lca3wU8lCqk="
           else
-            "sha256-pJsq2gKcTy44zbFbSAj6Kd5VZi095jKGkZqd8ceIz7E=";
+            "sha256-jDHoPG4NpNXVK35yNHe5JBkmaKNAixmmMEE0P9jcfnU=";
       };
     };
   }
