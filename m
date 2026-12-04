From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libical: use tag/hash, cmakeBool/cmakeFeature
Date: Fri, 04 Dec 2026 15:12:09 +0000
Message-ID: <597537.patch.8530f9ad304a@nixpkgs.nixlore.dev>
In-Reply-To: <597537@nixpkgs.nixlore.dev>
References: <597537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597537/commits/8530f9ad304a42a2230d873a8f008b756cbef719
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libical/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 5ecfbbe0b5be..785f90a98d6e 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libical";
     repo = "libical";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-KIMqZ6QAh+fTcKEYrcLlxgip91CLAwL9rwjUdKzBsQk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KIMqZ6QAh+fTcKEYrcLlxgip91CLAwL9rwjUdKzBsQk=";
   };
 
   strictDeps = true;
@@ -79,14 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DENABLE_GTK_DOC=False"
-    "-DLIBICAL_BUILD_EXAMPLES=False"
-    "-DGOBJECT_INTROSPECTION=${if withIntrospection then "True" else "False"}"
-    "-DICAL_GLIB_VAPI=${if withIntrospection then "True" else "False"}"
-    "-DSTATIC_ONLY=${if stdenv.hostPlatform.isStatic then "True" else "False"}"
+    (lib.cmakeBool "ENABLE_GTK_DOC" false)
+    (lib.cmakeBool "LIBICAL_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "GOBJECT_INTROSPECTION" withIntrospection)
+    (lib.cmakeBool "ICAL_GLIB_VAPI" withIntrospection)
+    (lib.cmakeBool "STATIC_ONLY" stdenv.hostPlatform.isStatic)
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "-DIMPORT_ICAL_GLIB_SRC_GENERATOR=${lib.getDev pkgsBuildBuild.libical}/lib/cmake/LibIcal/IcalGlibSrcGenerator.cmake"
+    (lib.cmakeFeature "IMPORT_ICAL_GLIB_SRC_GENERATOR" "${lib.getDev pkgsBuildBuild.libical}/lib/cmake/LibIcal/IcalGlibSrcGenerator.cmake")
   ];
 
   patches = [
