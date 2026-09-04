From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cargo: enable strictDeps, enabled structuredAttrs for binary derivation
Date: Fri, 04 Sep 2026 13:58:14 +0000
Message-ID: <559899.patch.e9c36d6b0fc5@nixpkgs.nixlore.dev>
In-Reply-To: <559899@nixpkgs.nixlore.dev>
References: <559899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559899/commits/e9c36d6b0fc59c7cce8b8be1031e543c93aceb3c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index f10e9a4ae8c8..ecbb2932eea9 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -176,6 +176,9 @@ rec {
     ]
     ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) gcc.cc.lib;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     postPatch = ''
       patchShebangs .
     '';
