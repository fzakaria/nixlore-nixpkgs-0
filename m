From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yb.ybPivHarnessTests: move env variables into env
Date: Wed, 19 Aug 2026 19:57:47 +0000
Message-ID: <554444.patch.64390c61b889@nixpkgs.nixlore.dev>
In-Reply-To: <554444@nixpkgs.nixlore.dev>
References: <554444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554444/commits/64390c61b889030282bb748047f208f8662604ae
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yb/yb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
index 5b5b174c3243..68e8847c714d 100644
--- a/pkgs/by-name/yb/yb/package.nix
+++ b/pkgs/by-name/yb/yb/package.nix
@@ -109,8 +109,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         ];
         buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
 
-        LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
-        BINDGEN_EXTRA_CLANG_ARGS = "-I${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.release_version}/include";
+        env = {
+          LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+          BINDGEN_EXTRA_CLANG_ARGS = "-I${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.release_version}/include";
+        };
 
         # Skip the normal build — we only want the test binaries.
         buildPhase = ''
