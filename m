From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gremlin-console: add riscv64-linux support
Date: Wed, 09 Dec 2026 10:15:48 +0000
Message-ID: <599775.patch.19d547ea732a@nixpkgs.nixlore.dev>
In-Reply-To: <599775@nixpkgs.nixlore.dev>
References: <599775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599775/commits/19d547ea732aae57423103cd6319bf5078ba9806
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gremlin-console/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gremlin-console/package.nix b/pkgs/by-name/gr/gremlin-console/package.nix
index 91b308f3c063..91a9e4d1073f 100644
--- a/pkgs/by-name/gr/gremlin-console/package.nix
+++ b/pkgs/by-name/gr/gremlin-console/package.nix
@@ -4,9 +4,10 @@
   stdenv,
   makeWrapper,
   openjdk11,
+  openjdk17,
 }:
 let
-  openjdk = openjdk11;
+  openjdk = if lib.meta.availableOn stdenv.hostPlatform openjdk11 then openjdk11 else openjdk17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gremlin-console";
