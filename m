From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {luajit,luajit_2_0,luajit_openresty}: Add powerpc64-linux to unsupported platforms
Date: Mon, 23 Mar 2026 17:58:27 +0000
Message-ID: <502746.patch.ca9f272bf967@nixpkgs.nixlore.dev>
In-Reply-To: <502746@nixpkgs.nixlore.dev>
References: <502746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502746/commits/ca9f272bf96770ff1b5b75b8ffcf56b74025e1ba
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official LuaJIT throws same error on powerpc64 as it does on powerpc64le.
---
 pkgs/development/interpreters/luajit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 2df24afc2fa3..91c706e4efa8 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -172,7 +172,9 @@ stdenv.mkDerivation (finalAttrs: {
       badPlatforms = [
         "loongarch64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/1278
         "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
-        "powerpc64le-linux" # `#error "No support for PPC64"`
+        # `#error "No support for PPC64"`
+        "powerpc64-linux"
+        "powerpc64le-linux"
       ];
       mainProgram = "lua";
       maintainers = with lib.maintainers; [
