From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pidginPackages.purple-googlechat: unstable-2021-10-18 -> 0-unstable-2025-09-09
Date: Thu, 18 Sep 2025 03:27:47 +0000
Message-ID: <443942.patch.10babdaabbfd@nixpkgs.nixlore.dev>
In-Reply-To: <443942@nixpkgs.nixlore.dev>
References: <443942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443942/commits/10babdaabbfdffa1e29e5dfb0560aeeca0c8dcf1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../purple-googlechat/default.nix               | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
index 66d5d1605e24..a9d6fdd68f5a 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
@@ -7,17 +7,18 @@
   json-glib,
   protobuf,
   protobufc,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "purple-googlechat";
-  version = "unstable-2021-10-18";
+  version = "0-unstable-2025-09-09";
 
   src = fetchFromGitHub {
     owner = "EionRobb";
     repo = "purple-googlechat";
-    rev = "56ba7f79883eca67d37629d365776f6c0b40abdc";
-    sha256 = "sha256-iTYVgYI9+6rqqBl5goeEAXpK8FgHDv0MmPsV/82reWA=";
+    rev = "653a6dde34e0f3e556ffb3b86c23d535f9a27d11";
+    hash = "sha256-7gi1lcog68Hdcm3qV2Wj+1K7grcusoi44hEwme0o26w=";
   };
 
   nativeBuildInputs = [ protobufc ];
@@ -31,11 +32,15 @@ stdenv.mkDerivation {
   PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
   PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
     homepage = "https://github.com/EionRobb/purple-googlechat";
     description = "Native Google Chat support for pidgin";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
   };
 }
