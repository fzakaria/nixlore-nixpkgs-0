From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-rs: mark as broken on cuda 13.4
Date: Sun, 11 Oct 2026 13:59:56 +0000
Message-ID: <572820.patch.d93a9f1ea781@nixpkgs.nixlore.dev>
In-Reply-To: <572820@nixpkgs.nixlore.dev>
References: <572820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572820/commits/d93a9f1ea78136d985e1c24dd2e00725adebed29
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-rs/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 8d7d31caf092..e7e48296088c 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -294,11 +294,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
         [ "x86_64-linux" ]
       else
         lib.platforms.unix;
-    problems = lib.optionalAttrs mklSupport {
-      broken-mkl-support = {
-        kind = "broken";
-        message = "mistral-rs' MKL support is currently broken.";
+    problems =
+      lib.optionalAttrs mklSupport {
+        broken-mkl-support = {
+          kind = "broken";
+          message = "mistral-rs' MKL support is currently broken.";
+        };
+      }
+      // lib.optionalAttrs (cudaSupport && (cudaPackages.cudaAtLeast "13.4")) {
+        unsupported-cuda-toolkit = {
+          kind = "broken";
+          message = "mistral-rs is not compatible with CUDA ${cudaPackages.cudaMajorMinorVersion}.";
+        };
       };
-    };
   };
 })
