From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dexed: Fix darwin build
Date: Sat, 16 May 2026 17:18:12 +0000
Message-ID: <521027.patch.e7a73d94b2bd@nixpkgs.nixlore.dev>
In-Reply-To: <521027@nixpkgs.nixlore.dev>
References: <521027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521027/commits/e7a73d94b2bdef19ed5f660c44afbae81517a6f0
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dexed/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index ded39871df76..b354a7135ade 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   cmake,
   pkg-config,
+  fetchpatch,
   libx11,
   libxrandr,
   libxinerama,
@@ -27,6 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9EbaME3kw2ptCWpaV9CnM0j5HOof264s5iFoOTcjwNg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-min-macos-version";
+      # https://github.com/asb2m10/dexed/pull/523
+      url = "https://github.com/asb2m10/dexed/commit/e41f1b8147bb6a5b7e9330a7ec6a598a1e74a524.patch";
+      sha256 = "sha256-8ZrAirXUACk8BJUPfA/LQORCUOqjSTsKoS9HFyrkvV8=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
