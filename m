From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 2.3.1 -> 2.4.0
Date: Thu, 24 Sep 2026 19:29:05 +0000
Message-ID: <566609.patch.7213586516dc@nixpkgs.nixlore.dev>
In-Reply-To: <566609@nixpkgs.nixlore.dev>
References: <566609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566609/commits/7213586516dc67c2628231acc733930da1287296
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/devenv/releases/tag/v2.4.0

Also bump the pinned cachix/nix fork to 2a2ff1045ef7361212d7eac0c062534538968de6.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/de/devenv/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 07d8712073b6..49da57e80666 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -26,16 +26,16 @@
 }:
 
 let
-  version = "2.3.1";
+  version = "2.4.0";
   devenvNixVersion = "2.35";
-  devenvNixRev = "b9b81726b38469c55b9706d80d37d6c73cc7f76c";
+  devenvNixRev = "2a2ff1045ef7361212d7eac0c062534538968de6";
 
   devenvNixSrc = fetchFromGitHub {
     name = "devenv-nix-${devenvNixVersion}-source";
     owner = "cachix";
     repo = "nix";
     rev = devenvNixRev;
-    hash = "sha256-3NT3yTvoRT7+rxLDNovpyeTDIJkZlBoO72rcu2x9Y9o=";
+    hash = "sha256-1CSuPNIbGyL2JJjOVg0KU7NWst1yZ6iXGDkiN/3bY5o=";
   };
 
   nix_components = (nixVersions.nixComponents_git.overrideSource devenvNixSrc).overrideScope (
@@ -54,11 +54,11 @@ buildRustPackage {
   src = fetchFromGitHub {
     owner = "cachix";
     repo = "devenv";
-    tag = "v2.3.1";
-    hash = "sha256-zZB/UVcdL0VWuAPEe/ALY7onj8Q18efSUdL3ZJlUspk=";
+    tag = "v${version}";
+    hash = "sha256-MCSbrGsgWXod/Qzk4v5tYO/fev1d5OcEGZ2vzVAvMfQ=";
   };
 
-  cargoHash = "sha256-oaBQMX8gTj/jFliJnfl+lO4yndSrorJT/Y3p2/YoRas=";
+  cargoHash = "sha256-ed2k0D5tp7tlvpqXdxr4uGJozI2gvW1Dvz1SSJDR4NI=";
 
   env = {
     RUSTFLAGS = "--cfg tracing_unstable";
