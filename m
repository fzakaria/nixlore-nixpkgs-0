From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcachefs-tools: fix riscv64-linux build
Date: Fri, 11 Dec 2026 08:55:25 +0000
Message-ID: <600686.patch.7e87a1f816dd@nixpkgs.nixlore.dev>
In-Reply-To: <600686@nixpkgs.nixlore.dev>
References: <600686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600686/commits/7e87a1f816dd8bef7ef8c2192ed722504bd2af3a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 58debff2a0e1..feb9878f7308 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/koverstreet/bcachefs-tools/commit/adef3bf68249ac674ddc2cbdfe8c7d0d153e15a8.diff";
       hash = "sha256-nQsL+1fTQ4ltVyTIwIpO9z9nS66Dtr6WTepBZQ0phL8=";
     })
+    # Fix build on riscv64
+    (fetchpatch {
+      url = "https://github.com/koverstreet/bcachefs-tools/commit/d19234c43081b1a2fa6d3a730d378645dff65b8d.diff";
+      hash = "";
+    })
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
