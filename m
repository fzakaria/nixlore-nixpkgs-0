From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] faac: fix meta.license
Date: Fri, 21 Aug 2026 15:19:53 +0000
Message-ID: <555094.patch.c557b9ed6b36@nixpkgs.nixlore.dev>
In-Reply-To: <555094@nixpkgs.nixlore.dev>
References: <555094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555094/commits/c557b9ed6b36492f2980fda7b0142100a81a95da
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faac/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index 464d17f16fa9..0db8a6b7fdb5 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -49,7 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/knik0/faac";
     pkgConfigModules = [ "faac" ];
     mainProgram = "faac";
-    license = lib.licenses.unfreeRedistributable;
+    license = with lib.licenses; [
+      # faac itself
+      lgpl21Plus
+      # frontend/getopt.h
+      isc
+      # frontend/getopt.c
+      bsd2
+      publicDomain
+    ];
     maintainers = with lib.maintainers; [ tmarkus ];
     platforms = lib.platforms.all;
   };
