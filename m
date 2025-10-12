From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: patch out Werror
Date: Sun, 12 Oct 2025 10:44:22 +0000
Message-ID: <451301.patch.63c863b8aa3f@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301/commits/63c863b8aa3f2c14e02f025baa87560072f3a455
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 8612bc2b6d3b..690e7fed57eb 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -41,6 +41,9 @@ flutter324.buildFlutterApplication rec {
   postPatch = ''
     rmdir assets/simple-icons
     ln -s ${simple-icons} assets/simple-icons
+
+    substituteInPlace linux/CMakeLists.txt \
+      --replace-fail " -Werror" ""
   '';
 
   nativeBuildInputs = [
@@ -60,9 +63,6 @@ flutter324.buildFlutterApplication rec {
     jdk17_headless # JDK version used by upstream CI
   ];
 
-  # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
-  CXXFLAGS = [ "-Wno-deprecated-literal-operator" ];
-
   # Based on https://github.com/ente-io/ente/blob/main/auth/linux/packaging/rpm/make_config.yaml
   # and https://github.com/ente-io/ente/blob/main/auth/linux/packaging/enteauth.appdata.xml
   desktopItems = [
