From: "Luna" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] llvmPackages.lld: clean up rebuild avoidance
Date: Mon, 29 Sep 2025 04:13:39 +0000
Message-ID: <447071.patch.3a4c1a332b60@nixpkgs.nixlore.dev>
In-Reply-To: <447071@nixpkgs.nixlore.dev>
References: <447071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447071/commits/3a4c1a332b60c5b5000921abfa8b0ba9bfc984e8
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lld/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 13ed24cdc701..015e6e23e48d 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -63,9 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ devExtraCmakeFlags;
 
-  # TODO: Remove on `staging`.
-  postPatch = "";
-
   # Musl's default stack size is too small for lld to be able to link Firefox.
   LDFLAGS = lib.optionalString stdenv.hostPlatform.isMusl "-Wl,-z,stack-size=2097152";
 
