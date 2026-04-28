From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openshadinglanguage: prefer postPatch over prePatch
Date: Tue, 28 Apr 2026 02:10:50 +0000
Message-ID: <514285.patch.2f1ec9fe15f3@nixpkgs.nixlore.dev>
In-Reply-To: <514285@nixpkgs.nixlore.dev>
References: <514285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514285/commits/2f1ec9fe15f3e5ae4adf631d685c6261ba001eac
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`prePatch` is rarely what is wanted, since it means most patches that
change the same hunk would not apply.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 3a8912a16314..800d0097ca64 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "LLVM_DIRECTORY" "${llvm}")
   ];
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace src/cmake/modules/FindLLVM.cmake \
       --replace-fail "NO_DEFAULT_PATH" ""
   '';
