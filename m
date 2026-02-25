From: "hakan-demirli" <ehdemirli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kissat: fix static build by setting AR for cross toolchains
Date: Wed, 25 Feb 2026 16:43:59 +0000
Message-ID: <494085.patch.9d89c3a58ec6@nixpkgs.nixlore.dev>
In-Reply-To: <494085@nixpkgs.nixlore.dev>
References: <494085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494085/commits/9d89c3a58ec622ed3492a959c8cdd46b81819aa2
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kissat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index 1983bc6b312e..0fb85747b31e 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     ./configure
 
+    # Kissat's configure only detects cross-compilation for *-linux-gnu-gcc,
+    # missing other cross toolchains (e.g. musl). Fix AR in the generated makefile.
+    substituteInPlace build/makefile \
+      --replace-fail "AR=ar" "AR=${stdenv.cc.targetPrefix}ar"
+
     runHook postConfigure
   '';
 
