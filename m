From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {libsForQt5,qt6Packages}.maplibre-native-qt: fix build with GCC 16
Date: Sat, 10 Oct 2026 07:36:06 +0000
Message-ID: <572372.patch.f04e8cb5ba2f@nixpkgs.nixlore.dev>
In-Reply-To: <572372@nixpkgs.nixlore.dev>
References: <572372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572372/commits/f04e8cb5ba2f1f0476cd40a86aba84040ca60f85
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/maplibre-native-qt/default.nix         | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/maplibre-native-qt/default.nix b/pkgs/development/libraries/maplibre-native-qt/default.nix
index 59c5eb12e71d..bf5379e1ba74 100644
--- a/pkgs/development/libraries/maplibre-native-qt/default.nix
+++ b/pkgs/development/libraries/maplibre-native-qt/default.nix
@@ -41,9 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  env.CXXFLAGS = toString [
-    "-DQT_NO_USE_NODISCARD_FILE_OPEN"
-  ];
+  env.CXXFLAGS = toString (
+    [
+      "-DQT_NO_USE_NODISCARD_FILE_OPEN"
+    ]
+    # vendored maplibre-native builds with -Werror and trips GCC 16's -Wsfinae-incomplete
+    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "16") [
+      "-Wno-error=sfinae-incomplete"
+    ]
+  );
 
   buildInputs = [
     qtlocation
