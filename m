From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: add riscv64 support
Date: Thu, 16 Jul 2026 17:15:46 +0000
Message-ID: <542653.patch.3e61a298c85a@nixpkgs.nixlore.dev>
In-Reply-To: <542653@nixpkgs.nixlore.dev>
References: <542653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542653/commits/3e61a298c85af3264cc4cb4030de28db5fb033a9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6be5c64d0c27..a6d8aee1fefb 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -294,6 +294,7 @@ let
           "i686" = "x86";
           "arm" = "arm";
           "aarch64" = "arm64";
+          "riscv64" = "riscv64";
         }
         .${platform.parsed.cpu.name} or (throw "no chromium Rosetta Stone entry for cpu: ${name}")
       );
@@ -950,6 +951,12 @@ let
         mkdir -p third_party/node/linux/node-linux-x64/bin${lib.optionalString ungoogled " third_party/jdk/current/bin/"}
         ln -sf "${pkgsBuildHost.nodejs}/bin/node" third_party/node/linux/node-linux-x64/bin/node
         ln -s "${pkgsBuildHost.jdk17_headless}/bin/java" third_party/jdk/current/bin/
+      ''
+      + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+        substituteInPlace third_party/node/node.py --replace-fail 'cmd = [GetBinaryPath()] + cmd_parts' 'cmd = [GetBinaryPath(), "--no-liftoff", "--wasm-num-compilation-tasks=0"] + cmd_parts'
+        substituteInPlace third_party/swiftshader/src/Reactor/BUILD.gn --replace-fail 'llvm_dir = "../../third_party/llvm-10.0"' 'llvm_dir = "../../third_party/llvm-16.0"'
+      ''
+      + ''
 
         # Allow building against system libraries in official builds
         sed -i 's/OFFICIAL_BUILD/GOOGLE_CHROME_BUILD/' tools/generate_shim_headers/generate_shim_headers.py
@@ -1139,6 +1146,9 @@ let
         use_typescript_go = false;
         devtools_use_typescript_go = false;
       }
+      // lib.optionalAttrs stdenv.hostPlatform.isRiscV64 {
+        enable_swiftshader = false;
+      }
       // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
       // (extraAttrs.gnFlags or { })
     );
