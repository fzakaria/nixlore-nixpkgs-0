From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool: add missing system libs
Date: Thu, 05 Nov 2026 22:45:48 +0000
Message-ID: <583808.patch.d59e71131c8e@nixpkgs.nixlore.dev>
In-Reply-To: <583808@nixpkgs.nixlore.dev>
References: <583808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583808/commits/d59e71131c8ecbe58ada514720ebcda30a1b1068
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-tool/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index edd5dc9be5dd..3137fb9d1e2c 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
   udev,
 }:
 
@@ -20,7 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-gc/diU6reAaFnar1HZ4tMzYsGo8k3LH35g9Er5T8xas=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ udev ];
+
+  buildInputs = [
+    libgit2
+    udev
+  ];
 
   meta = {
     description = "Swiss army knife for Framework laptops";
