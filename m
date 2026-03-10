From: "Pignated" <91336649+Pignated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ufbt: Change how env variables are set
Date: Tue, 10 Mar 2026 01:22:21 +0000
Message-ID: <498413.patch.e8855e61d803@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/e8855e61d8037a66498ea98cf20cbf3bee77b706
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/uf/ufbt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index 22962f80b9d2..a3f716faf95b 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -86,11 +86,11 @@ python3Packages.buildPythonApplication rec {
   makeWrapperArgs = [
     "--set FBT_NOENV 1"
     "--set UFBT_SDK_PATH ${flipper-sdk}"
-    "--set UFBT_OPENOCD ${lib.getBin openocd}/bin/openocd"
-    "--set UFBT_DFUUTIL ${lib.getBin dfu-util}/bin/dfu-util"
-    "--set UFBT_CLANGD ${lib.getBin llvmPackages.clang-unwrapped}/bin/clangd"
-    "--set UFBT_PROTOC ${lib.getBin protobuf}/bin/protoc"
-    "--set UFBT_HEATSHRINK ${lib.getBin heatshrink}/bin/heatshrink"
+    "--set UFBT_OPENOCD ${lib.getExe openocd}"
+    "--set UFBT_DFUUTIL ${lib.getExe dfu-util}"
+    "--set UFBT_CLANGD ${lib.getExe llvmPackages.clang-unwrapped}"
+    "--set UFBT_PROTOC ${lib.getExe protobuf}"
+    "--set UFBT_HEATSHRINK ${lib.getExe heatshrink}"
     "--set UFBT_TOOLCHAIN_BINDIR ${gcc-arm-13-2}/bin"
     "--prefix PYTHONPATH : ${scons}/lib/python${python3.pythonVersion}/site-packages"
     "--prefix PATH : ${
