From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luajit_openresty: fix luaAttr for the lua package set
Date: Mon, 28 Sep 2026 19:30:33 +0000
Message-ID: <567986.patch.ea8f81c9f422@nixpkgs.nixlore.dev>
In-Reply-To: <567986@nixpkgs.nixlore.dev>
References: <567986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567986/commits/ea8f81c9f422027e2a832bf27ac1c7ecc3b7d4cb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/openresty.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/luajit/openresty.nix b/pkgs/development/interpreters/luajit/openresty.nix
index c51837773b0d..856bad91c6ae 100644
--- a/pkgs/development/interpreters/luajit/openresty.nix
+++ b/pkgs/development/interpreters/luajit/openresty.nix
@@ -33,6 +33,9 @@ in
 callPackage ./default.nix {
   inherit version;
 
+  # default luaAttr would be luajit_2_1, the wrong interpreter for the lua package set
+  luaAttr = "luajit_openresty";
+
   src = if stdenv.hostPlatform.isRiscV64 then srcWithRiscv64Port else src;
 
   extraMeta = {
