From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chromium: copy expression of `typescript_7` from unstable
Date: Thu, 08 Oct 2026 14:40:28 +0000
Message-ID: <571753.patch.58e347607ca5@nixpkgs.nixlore.dev>
In-Reply-To: <571753@nixpkgs.nixlore.dev>
References: <571753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571753/commits/58e347607ca54db0238ca02a6f093b883b6ccbf3
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to match the structure of `typescript` from unstable to unbreak
building M155.

Partial revert of 05dd065bf2679d23415d68dd30102de9a99b4265

Not-cherry-picked-because: build failure is specific to 26.05
---
 .../networking/browsers/chromium/common.nix   |  4 +--
 .../networking/browsers/chromium/default.nix  | 35 ++++++++++++++++++-
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index c79a47b5cb89..6ddde6f22628 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -965,8 +965,8 @@ let
         ln -s "${buildPackages.rustc}/bin/rustc" third_party/rust-toolchain/bin/rustc
       ''
       + lib.optionalString (chromiumVersionAtLeast "154") ''
-        mkdir -p third_party/typescript/linux-amd64/src/lib
-        ln -sv ${buildPackages.typescript}/bin/tsc third_party/typescript/linux-amd64/src/lib/tsc
+        mkdir -p third_party/typescript/linux-amd64/src
+        ln -sv ${buildPackages.typescript}/lib/typescript third_party/typescript/linux-amd64/src/lib
 
         mkdir -p third_party/devtools-frontend/src/third_party/esbuild
         ln -sv ${esbuild}/bin/esbuild third_party/devtools-frontend/src/third_party/esbuild/esbuild
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index fc5b649c4c3b..635f924d1ba7 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -71,7 +71,40 @@ let
             cargo
             rustfmt
             ;
-          typescript = buildPackages.typescript-go;
+
+          # Copy of typescript_7 (typescript-go) from unstable
+          # to include https://github.com/NixOS/nixpkgs/pull/559777
+          typescript = buildPackages.buildGoModule (finalAttrs: {
+            pname = "typescript";
+            version = "7.0.2";
+
+            src = buildPackages.fetchFromGitHub {
+              owner = "microsoft";
+              repo = "typescript";
+              tag = "v${finalAttrs.version}";
+              hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
+            };
+
+            modRoot = "tsc";
+
+            vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
+
+            tags = [ "noembed" ];
+
+            ldflags = [ "-s" ];
+
+            subPackages = [ "cmd/tsgo" ];
+
+            postInstall = ''
+              lib_dir="$out/lib/${finalAttrs.pname}"
+              mkdir -p "$lib_dir"
+              cp -r internal/bundled/libs/. "$lib_dir"
+
+              mv "$out/bin/tsgo" "$lib_dir/tsc"
+
+              ln -s "$lib_dir/tsc" "$out/bin/tsc"
+            '';
+          });
         };
         pkgsBuildBuild = pkgsBuildBuild // {
           inherit (pkgsBuildBuild.rustPackages_1_98) rustc;
