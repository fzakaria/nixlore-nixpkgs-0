From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maturin: replace testers.testVersion with versionCheckHook
Date: Tue, 17 Nov 2026 02:55:49 +0000
Message-ID: <589291.patch.fc191ed290a0@nixpkgs.nixlore.dev>
In-Reply-To: <589291@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291/commits/fc191ed290a04f8a9c07e74d89e313e91fdca0dc
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maturin/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 661e8db5fe24..e15e6fa3f35f 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -4,11 +4,10 @@
   fetchFromGitHub,
   rustPlatform,
   libiconv,
-  testers,
   nix-update-script,
-  maturin,
   python3Packages,
   pkg-config,
+  versionCheckHook,
   zstd,
 }:
 
@@ -36,12 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
-  # Requires network access, fails in sandbox.
-  doCheck = false;
+  nativeCheckInputs = [ versionCheckHook ];
 
   passthru = {
     tests = {
-      version = testers.testVersion { package = maturin; };
       pyo3 = python3Packages.callPackage ./pyo3-test {
         pyproject = true;
         buildAndTestSubdir = "examples/word-count";
