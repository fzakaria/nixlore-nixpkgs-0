From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meli: fix cross compilation
Date: Sat, 24 Oct 2026 21:00:43 +0000
Message-ID: <578497.patch.010c33d4430e@nixpkgs.nixlore.dev>
In-Reply-To: <578497@nixpkgs.nixlore.dev>
References: <578497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578497/commits/010c33d4430e7dc7737fef3c8b39ad76942049d4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/me/meli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index 7a9bfc91a060..9032a7f66bf3 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -10,7 +10,7 @@
   installShellFiles,
   makeWrapper,
   mandoc,
-  rustfmt,
+  buildPackages,
   file,
   writableTmpDirAsHomeHook,
 
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage rec {
     makeWrapper
     mandoc
     rustPlatform.bindgenHook
-    (rustfmt.override { asNightly = true; })
+    (buildPackages.rustfmt.override { asNightly = true; })
   ];
 
   buildInputs = [
