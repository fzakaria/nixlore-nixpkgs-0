From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse, clickhouse-lts: disable own hermetic build
Date: Fri, 02 Oct 2026 16:06:01 +0000
Message-ID: <569495.patch.051d2dea0357@nixpkgs.nixlore.dev>
In-Reply-To: <569495@nixpkgs.nixlore.dev>
References: <569495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569495/commits/051d2dea0357fce6dda7fd3e90acce6c71aedc52
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index b1bf61bf8b46..1f3840418900 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -194,6 +194,7 @@ llvmStdenv.mkDerivation (finalAttrs: {
     "-DENABLE_DELTA_KERNEL_RS=0"
     "-DENABLE_XRAY=OFF"
     "-DCOMPILER_CACHE=disabled"
+    "-DDISABLE_HERMETIC_BUILD=ON"
   ]
   ++ lib.optional (
     stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64
