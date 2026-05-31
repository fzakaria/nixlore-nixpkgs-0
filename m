From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wf-touch: fix build failure
Date: Sun, 31 May 2026 20:45:42 +0000
Message-ID: <526498.patch.b6912b8631ac@nixpkgs.nixlore.dev>
In-Reply-To: <526498@nixpkgs.nixlore.dev>
References: <526498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526498/commits/b6912b8631acb31fe5cf50f3188a1dfced64ea68
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-touch/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
index 2c32f563db2d..c0afb5ab774b 100644
--- a/pkgs/by-name/wf/wf-touch/package.nix
+++ b/pkgs/by-name/wf/wf-touch/package.nix
@@ -14,15 +14,19 @@
 
 stdenv.mkDerivation {
   pname = "wf-touch";
-  version = "0-unstable-2021-03-19";
+  version = "0-unstable-2025-02-11";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wf-touch";
-    rev = "8974eb0f6a65464b63dd03b842795cb441fb6403";
-    hash = "sha256-MjsYeKWL16vMKETtKM5xWXszlYUOEk3ghwYI85Lv4SE=";
+    rev = "093d8943df03cc8a2667990a065513c1bf2b57e0";
+    hash = "sha256-gEBwXTd42UePgxI8rYmdLBF6cVagmtVANYzeleq0c7s=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     pkg-config
@@ -30,12 +34,17 @@ stdenv.mkDerivation {
     ninja
   ];
 
-  buildInputs = [ doctest ];
-
   propagatedBuildInputs = [ glm ];
 
   mesonBuildType = "release";
 
+  postPatch = ''
+    # doctest is header-only, fix the meson build to not try to link against a library
+    substituteInPlace meson.build \
+      --replace-fail "doctest = dependency('doctest', required: get_option('tests'))" \
+      "doctest = declare_dependency(include_directories: include_directories('${doctest}/include'))"
+  '';
+
   # Patch wf-touch to generate pkgconfig
   patches = fetchpatch {
     url = "https://raw.githubusercontent.com/horriblename/hyprgrass/736119f828eecaed2deaae1d6ff1f50d6dabaaba/nix/wf-touch.patch";
