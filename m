From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letos: 4.0.3 -> 4.0.4
Date: Sun, 22 Nov 2026 17:20:02 +0000
Message-ID: <591789.patch.503f23b9d93a@nixpkgs.nixlore.dev>
In-Reply-To: <591789@nixpkgs.nixlore.dev>
References: <591789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591789/commits/503f23b9d93ab939e0771c427b6a05e96aef6cbf
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pawelsalawa/letos/releases/tag/4.0.4

Implementation details:
* Drop postPatch and qtWrapperArgs due to
  https://github.com/pawelsalawa/letos/commit/e94aa2c63582373cd8c381b035089acaeff2faae.
* Use "WITH_UNIX_FAV" CMake option to keep various files installed in
  the expected locations (e.g. icons), due to
  https://github.com/pawelsalawa/letos/commit/e9999c532faf92a36b94d79526ba09cc447bae4d.
---
 pkgs/by-name/le/letos/package.nix | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/le/letos/package.nix b/pkgs/by-name/le/letos/package.nix
index d598fdb5bcef..db072dbe899f 100644
--- a/pkgs/by-name/le/letos/package.nix
+++ b/pkgs/by-name/le/letos/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "letos";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "pawelsalawa";
     repo = "letos";
     tag = finalAttrs.version;
-    hash = "sha256-//04MG1uLxNzbU3MEccVLp7L1pfZGC0pj3/Dw3+/SSE=";
+    hash = "sha256-xcPnUE1T6SVogrRJ75/j+LkTrcM8Vy9rurw6q6jtyU0=";
   };
 
   nativeBuildInputs = [
@@ -39,32 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  postPatch = ''
-    substituteInPlace Letos/letos/main.cpp \
-      --replace-fail \
-        'qunsetenv("QT_PLUGIN_PATH");' \
-        'qputenv("QT_PLUGIN_PATH", qgetenv("NIXPKGS_LETOS_QT_PLUGIN_PATH"));'
-  '';
-
   cmakeDir = "../Letos";
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" false)
+    # Enable Unix favored layout (i.e. FHS) and install it system-wide. Select
+    # this only if you are a system administrator or distro packager.
+    (lib.cmakeBool "WITH_UNIX_FAV" true)
   ]
   ++ lib.optionals includeOfficialPlugins [
     (lib.cmakeFeature "SYS_PLUGINS_DIR" "${letos-plugins}/lib/letos")
   ];
 
-  qtWrapperArgs = [
-    "--set"
-    "NIXPKGS_LETOS_QT_PLUGIN_PATH"
-    (lib.makeSearchPath "lib/qt-6/plugins" [
-      qt6.qtbase
-      qt6.qtsvg
-      qt6.qtwayland
-    ])
-  ];
-
   postInstall = ''
     for size in 16 48 256; do
       mv \
