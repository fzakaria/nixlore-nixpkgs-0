From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode-extensions.vadimcn.vscode-lldb: enable structuredAttrs for adapter
Date: Wed, 25 Nov 2026 11:36:55 +0000
Message-ID: <593007.patch.5a7889e499cd@nixpkgs.nixlore.dev>
In-Reply-To: <593007@nixpkgs.nixlore.dev>
References: <593007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593007/commits/5a7889e499cdcce767d1445f7a3e8ed6455c8e17
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/vadimcn.vscode-lldb/adapter.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
index 726703c99c51..8f84e16a9ddd 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
@@ -22,20 +22,24 @@ let
       "/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver"
     else
       "${lib.getBin lldb}/bin/lldb-server";
-  LLVM_TRIPLE = stdenv.buildPlatform.rust.rustcTarget;
+  LLVM_TRIPLE = lib.replaceString "-" "_" stdenv.buildPlatform.rust.rustcTarget;
 in
 rustPlatform.buildRustPackage {
   pname = "${pname}-adapter";
   inherit version src;
 
+  __structuredAttrs = true;
+
   inherit cargoHash;
 
   # Environment variables, based on <https://github.com/vadimcn/codelldb/blob/master/cargo_config.unix.toml>
   # The LLDB_* variables are used in adapter/lldb/build.rs.
-  "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";
-  "CXX_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/c++";
-  LLDB_DYLIB = "${lib.getLib lldb}/lib/liblldb${stdenv.hostPlatform.extensions.sharedLibrary}";
-  LLDB_INCLUDE = "${lib.getDev lldb}/include";
+  env = {
+    "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";
+    "CXX_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/c++";
+    LLDB_DYLIB = "${lib.getLib lldb}/lib/liblldb${stdenv.hostPlatform.extensions.sharedLibrary}";
+    LLDB_INCLUDE = "${lib.getDev lldb}/include";
+  };
 
   nativeBuildInputs = [
     makeWrapper
