From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: build as x86_64-v1
Date: Sun, 20 Sep 2026 18:00:38 +0000
Message-ID: <565298.patch.f524e06f7673@nixpkgs.nixlore.dev>
In-Reply-To: <565298@nixpkgs.nixlore.dev>
References: <565298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565298/commits/f524e06f7673e2b1273f2cef8ff8f6ff2ff86030
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 4616222f3363..99c3deedb29a 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -192,6 +192,7 @@ llvmStdenv.mkDerivation (finalAttrs: {
     "-DENABLE_XRAY=OFF"
     "-DCOMPILER_CACHE=disabled"
   ]
+  ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) "-DX86_ARCH_LEVEL=1"
   ++ lib.optional (
     stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64
   ) "-DNO_ARMV81_OR_HIGHER=1";
