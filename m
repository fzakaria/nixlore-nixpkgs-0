From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] openshadinglanguage: explicitly disable Qt to avoid warnings
Date: Tue, 28 Apr 2026 02:10:49 +0000
Message-ID: <514285.patch.5cdc846972cb@nixpkgs.nixlore.dev>
In-Reply-To: <514285@nixpkgs.nixlore.dev>
References: <514285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514285/commits/5cdc846972cb4d8a7f86b5b07cc3a583a7c690f2
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise build logs have some scary red output about it missing.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index a8e4eac90d0c..3a8912a16314 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
+    (lib.cmakeBool "USE_QT" false)
+
     # Build system implies llvm-config and llvm-as are in the same directory.
     # Override defaults.
     (lib.cmakeFeature "LLVM_BC_GENERATOR" "${clang}/bin/clang++")
