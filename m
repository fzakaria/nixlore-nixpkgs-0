From: "cloudglides" <cloudglides@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lookout: enable structuredAttrs and strictDeps
Date: Sat, 15 Aug 2026 17:51:12 +0000
Message-ID: <553047.patch.48af6449e9f8@nixpkgs.nixlore.dev>
In-Reply-To: <553047@nixpkgs.nixlore.dev>
References: <553047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553047/commits/48af6449e9f8e0d99a129e33718d59fd8f3e9bb3
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookout/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
index 63e169bc1a71..86937e39abf8 100644
--- a/pkgs/by-name/lo/lookout/package.nix
+++ b/pkgs/by-name/lo/lookout/package.nix
@@ -26,6 +26,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lookout";
   version = "0.3.10";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "hackclub";
     repo = "lookout";
@@ -61,8 +64,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  env.LIBCLANG_PATH = "${libclang.lib}/lib";
-  BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${stdenv.cc.libc.dev}/include -isystem ${libclang.lib}/lib/clang/${lib.versions.major libclang.version}/include";
+  env = {
+    LIBCLANG_PATH = "${libclang.lib}/lib";
+    BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${stdenv.cc.libc.dev}/include -isystem ${libclang.lib}/lib/clang/${lib.versions.major libclang.version}/include";
+  };
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
