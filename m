From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuliprox: disable tests in 3.2.0
Date: Sat, 13 Dec 2025 17:08:33 +0000
Message-ID: <470495.patch.b2d371751a33@nixpkgs.nixlore.dev>
In-Reply-To: <470495@nixpkgs.nixlore.dev>
References: <470495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470495/commits/b2d371751a33c8942f25f3b738b28125c6b251b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests are broken in this version and will return an error
no method named `is_ok` found for opaque type `impl futures::Future<Output = Result<Vec<api_user::TargetUser>, std::io::Error>>` in the current scope

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit e7d19ef88b7cc82b64affdb8fae734fbb825259f)
---
 pkgs/by-name/tu/tuliprox/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
index 0b5cab8ec578..98b049f12be4 100644
--- a/pkgs/by-name/tu/tuliprox/package.nix
+++ b/pkgs/by-name/tu/tuliprox/package.nix
@@ -56,6 +56,9 @@ rustPlatform.buildRustPackage rec {
     popd
   '';
 
+  # Tests don't compile in 3.2.0
+  doCheck = lib.versionAtLeast version "3.2.1";
+
   checkFlags = [
     "--skip=processing::parser::xmltv::tests::normalize"
     "--skip=processing::parser::xtream::tests::test_read_json_file_into_struct"
