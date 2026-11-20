From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: fix hydra log exhaustion
Date: Fri, 20 Nov 2026 09:20:54 +0000
Message-ID: <590778.patch.7cb70fa548d1@nixpkgs.nixlore.dev>
In-Reply-To: <590778@nixpkgs.nixlore.dev>
References: <590778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590778/commits/7cb70fa548d14e7f127486de56ba0afa0494648d
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/aotriton/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index 45537833c8b5..1b3e6954eae7 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -97,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     CXXFLAGS = finalAttrs.env.CFLAGS;
     TRITON_STORE_BINARY_ONLY = 1; # reduce triton disk space usage
     AOTRITON_GIT_TREESHA1 = "35bfbd0ebe2fd774e97cdc12421592c23f59abfe"; # git rev-parse 'HEAD^{tree}'
+    TRITON_DEFAULT_FP_FUSION = "1"; # Silence warning introduced in triton 3.9 https://github.com/triton-lang/triton/pull/12479
   };
 
   nativeBuildInputs = [
