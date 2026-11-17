From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maturin: use python3Packages instead of python3.pkgs
Date: Tue, 17 Nov 2026 02:55:48 +0000
Message-ID: <589291.patch.20310e4ffcb1@nixpkgs.nixlore.dev>
In-Reply-To: <589291@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291/commits/20310e4ffcb1aeab6dc0bac384d2918c963b93d1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maturin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 8e86f54f98db..661e8db5fe24 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -7,7 +7,7 @@
   testers,
   nix-update-script,
   maturin,
-  python3,
+  python3Packages,
   pkg-config,
   zstd,
 }:
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     tests = {
       version = testers.testVersion { package = maturin; };
-      pyo3 = python3.pkgs.callPackage ./pyo3-test {
+      pyo3 = python3Packages.callPackage ./pyo3-test {
         pyproject = true;
         buildAndTestSubdir = "examples/word-count";
         preConfigure = "";
