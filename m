From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] schemesh: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:41 +0000
Message-ID: <600694.patch.7290e92b6bfe@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/7290e92b6bfe963e68cea879bf615559ed5510c2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemesh/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
index 29d2b168f854..73ad85533124 100644
--- a/pkgs/by-name/sc/schemesh/package.nix
+++ b/pkgs/by-name/sc/schemesh/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     ulimit -n 128
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    chez # Makefile runs scheme to find the Chez Scheme directory
+  ];
+
   buildInputs = [
     chez
     libuuid
