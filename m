From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] llvmPackages.lldb-manpages: run install hooks
Date: Sat, 05 Sep 2026 00:55:50 +0000
Message-ID: <560068.patch.d8bfc5b26ccd@nixpkgs.nixlore.dev>
In-Reply-To: <560068@nixpkgs.nixlore.dev>
References: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068/commits/d8bfc5b26ccd39293382280aace6d0249b42c15c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 5e28acea7be6..89ec2a3ede13 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -223,8 +223,12 @@ stdenv.mkDerivation (
 
     # manually install lldb man page
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/share/man/man1
       install docs/man/lldb.1 -t $out/share/man/man1/
+
+      runHook postInstall
     '';
 
     postPatch = null;
