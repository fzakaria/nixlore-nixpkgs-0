From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lapack-reference: enable strictDeps
Date: Tue, 24 Nov 2026 14:31:58 +0000
Message-ID: <592591.patch.aac36aba0475@nixpkgs.nixlore.dev>
In-Reply-To: <592591@nixpkgs.nixlore.dev>
References: <592591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592591/commits/aac36aba047543c5a95ddf4b3744efcf6ef35a92
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack-reference/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index 2e03a1e46a75..d038f083b047 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  strictDeps = true;
+
   # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
   hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [
     "stackprotector"
