From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] llvmPackages.lldb: check scripting support
Date: Sat, 05 Sep 2026 00:55:46 +0000
Message-ID: <560068.patch.d4f4e777a0c0@nixpkgs.nixlore.dev>
In-Reply-To: <560068@nixpkgs.nixlore.dev>
References: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068/commits/d4f4e777a0c0eb5a971e62da96a7479e6014c2c1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lldb/default.nix        | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 5fb0860f02b6..0dad0d8551b3 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -162,6 +162,21 @@ stdenv.mkDerivation (
       version=${release_version}
     '';
 
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      pythonOutput=$($out/bin/lldb --batch -o 'script print(1000+100+10+1)' 2>&1)
+      echo "$pythonOutput"
+      grep -Fx 1111 <<< "$pythonOutput"
+
+      luaOutput=$($out/bin/lldb --batch --script-language lua \
+        -o 'script io.stdout:write(1000+100+10+1, "\n")' 2>&1)
+      echo "$luaOutput"
+      grep -Fx 1111 <<< "$luaOutput"
+
+      runHook postInstallCheck
+    '';
+
     postInstall =
       let
         # Needed after https://github.com/llvm/llvm-project/commit/5f0f0fcd62227fb864203acc1a57e3ebf7a254a3
