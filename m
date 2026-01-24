From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: fix cygwin build
Date: Sat, 24 Jan 2026 18:44:26 +0000
Message-ID: <483426.patch.e73a1743e7b5@nixpkgs.nixlore.dev>
In-Reply-To: <483426@nixpkgs.nixlore.dev>
References: <483426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483426/commits/e73a1743e7b54859e511dcc969523056b2694466
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/modular/src/libstore/package.nix    | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index 6c5978bfd7e8..3039120e37dc 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -25,7 +25,8 @@
 
   withAWS ?
     # Default is this way because there have been issues building this dependency
-    lib.meta.availableOn stdenv.hostPlatform aws-c-common,
+    # TODO: aws-crt-cpp is broken on cygwin, find a good way to check that here
+    lib.meta.availableOn stdenv.hostPlatform aws-c-common && !stdenv.hostPlatform.isCygwin,
 }:
 
 mkMesonLibrary (finalAttrs: {
