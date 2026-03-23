From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luajit_openresty: Remove powerpc64le-linux from badPlatforms
Date: Mon, 23 Mar 2026 17:58:28 +0000
Message-ID: <502746.patch.f15c217e4a08@nixpkgs.nixlore.dev>
In-Reply-To: <502746@nixpkgs.nixlore.dev>
References: <502746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502746/commits/f15c217e4a08bfa6ecbaec8e3d4fa2778a5e25b9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerpc64 and powerpc64le are supported since at least 2.1-20201001.
powerpc64 ELFv1 (our default ABI target) builds, but suffers from an issue with memory allocations.
---
 pkgs/development/interpreters/luajit/openresty.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/interpreters/luajit/openresty.nix b/pkgs/development/interpreters/luajit/openresty.nix
index c8bf0cfd50e8..2321f87f524e 100644
--- a/pkgs/development/interpreters/luajit/openresty.nix
+++ b/pkgs/development/interpreters/luajit/openresty.nix
@@ -15,5 +15,17 @@ callPackage ./default.nix rec {
     hash = "sha256-SICmM+/dvp/36UAWAH0l7D938iFDimnoKBOjlOodrCY=";
   };
 
+  extraMeta = {
+    badPlatforms = [
+      "loongarch64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/1278
+      "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
+      # 64-bit POWER (LE and BE, either ELF ABI version on the latter) *is* supported, but ELFv1 powerpc64-linux has an
+      # issue with memory allocation
+      # https://github.com/openresty/luajit2/issues/258
+      # Both BE ABI versions use the same double though, so would have to inspect stdenv to differentiate.
+      "powerpc64-linux"
+    ];
+  };
+
   inherit self passthruFun;
 }
