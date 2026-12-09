From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gremlin-server: add riscv64-linux support
Date: Wed, 09 Dec 2026 10:15:49 +0000
Message-ID: <599775.patch.cf05f6586af3@nixpkgs.nixlore.dev>
In-Reply-To: <599775@nixpkgs.nixlore.dev>
References: <599775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599775/commits/cf05f6586af36839bfa1f6e7599428f0dacffb4d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gremlin-server/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gremlin-server/package.nix b/pkgs/by-name/gr/gremlin-server/package.nix
index 8e7adfee898e..03b138709c57 100644
--- a/pkgs/by-name/gr/gremlin-server/package.nix
+++ b/pkgs/by-name/gr/gremlin-server/package.nix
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
   pname = "gremlin-server";
