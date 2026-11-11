From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flex: 2.6.4 -> 2.7.17
Date: Wed, 11 Nov 2026 21:00:49 +0000
Message-ID: <586905.patch.c96945bd87a9@nixpkgs.nixlore.dev>
In-Reply-To: <586905@nixpkgs.nixlore.dev>
References: <586905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586905/commits/c96945bd87a9eff54f9a586d6637b8f334280490
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://raw.githubusercontent.com/westes/flex/refs/tags/v2.7.17/NEWS

diff: https://github.com/westes/flex/compare/v2.6.4...v2.7.17
---
 pkgs/by-name/fl/flex/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fl/flex/package.nix b/pkgs/by-name/fl/flex/package.nix
index 420322fa2e3e..9328d0b0f725 100644
--- a/pkgs/by-name/fl/flex/package.nix
+++ b/pkgs/by-name/fl/flex/package.nix
@@ -15,28 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flex";
-  version = "2.6.4";
+  version = "2.7.17";
 
   src = fetchurl {
     url = "https://github.com/westes/flex/releases/download/v${finalAttrs.version}/flex-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6HquAyvwfCb4WsDtMlCZjDdiHZX4vXSLMfFbM8Re6ZU=";
+    hash = "sha256-Wz1paUsou750Vjowdfrfzq4Mn4rCoJKxqu5acOBnzc0=";
   };
 
-  patches = [
-    (fetchurl {
-      # Also upstream, will be part of 2.6.5
-      # https://github.com/westes/flex/commit/24fd0551333e
-      name = "glibc-2.26.patch";
-      url = "https://raw.githubusercontent.com/lede-project/source/0fb14a2b1ab2f82ce63f4437b062229d73d90516/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";
-      hash = "sha256-eSDA0hIIfQbXx0DP1dTQU2uIqBxIXjbB6O+E134g91Y=";
-    })
-    (fetchurl {
-      name = "gcc-15.patch";
-      url = "https://github.com/westes/flex/commit/bf254c75b1e0d2641ebbd7fc85fb183f36a62ea7.patch";
-      hash = "sha256-Bnv23M2K1Qf7pEaEz0ueSNzTCdjMTDiMm+H7JaxUISs=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs tests
   ''
