From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lsof: split `man` output
Date: Thu, 30 Jul 2026 23:36:31 +0000
Message-ID: <547587.patch.9abff154cf67@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/9abff154cf677fd753c95c589e01d13a1894d5f2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
- out: 276K -> 236K
- man: 0 -> 40K
---
 pkgs/by-name/ls/lsof/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 66e9944c3b2c..f7b2c716a141 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   enableParallelBuilding = true;
+  outputs = [
+    "out"
+    "man"
+  ];
 
   postPatch = ''
     patchShebangs --build lib/dialects/*/Mksrc
