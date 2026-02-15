From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 18:46:14 +0000
Message-ID: <490782.patch.032eb28943fd@nixpkgs.nixlore.dev>
In-Reply-To: <490782@nixpkgs.nixlore.dev>
References: <490782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490782/commits/032eb28943fdff2ed55582f2d7687522f6e54e37
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index d8a654779866..93e57cc8952d 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -38,11 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
-  CFLAGS = [
-    "-O3"
-    "-funroll-loops"
-  ];
-  CXXFLAGS = [ "-O3" ];
+  env = {
+    CFLAGS = toString [
+      "-O3"
+      "-funroll-loops"
+    ];
+    CXXFLAGS = toString [ "-O3" ];
+  };
 
   patches = [ ./package.patch ];
   doCheck = true;
