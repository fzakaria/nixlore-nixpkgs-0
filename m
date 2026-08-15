From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] llvmPackages.lldb: enable strictDeps
Date: Sat, 15 Aug 2026 20:48:43 +0000
Message-ID: <553112.patch.c9ada647b9b3@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/c9ada647b9b395fbb968032dd4b9fa315b05d540
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 75bdebc71906..fdd8ccf0914f 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -109,6 +109,8 @@ stdenv.mkDerivation (
       darwin.bootstrap_cmds
     ];
 
+    strictDeps = true;
+
     hardeningDisable = [ "format" ];
 
     cmakeFlags = [
