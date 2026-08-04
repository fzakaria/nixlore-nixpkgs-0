From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isabelle: only run checkPhase on platforms with z3
Date: Tue, 04 Aug 2026 02:11:13 +0000
Message-ID: <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
In-Reply-To: <549004@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004/commits/f4f1ad16929923a0841134b2446085fc8ec467dc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 69c827ebd6a0..c1f97a61cc89 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -211,7 +211,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.dirname}${lib.optionalString stdenv.hostPlatform.isDarwin ".app"}";
 
-  doCheck = stdenv.hostPlatform.system != "aarch64-linux";
+  # The z3 version isabelle uses is only built for x86_64
+  # even though it can work on apple-silicon with rosetta, leave this up to the user
+  doCheck = stdenv.hostPlatform.isx86_64;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
   postUnpack = lib.optionalString stdenv.hostPlatform.isDarwin ''
