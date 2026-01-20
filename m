From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mvfst: 2025.10.13.00 -> 2026.01.19.00
Date: Tue, 20 Jan 2026 02:26:20 +0000
Message-ID: <481833.patch.8c8e5e886df7@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833/commits/8c8e5e886df7e1aad57084c78e8bc94dc772bc68
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/mvfst/compare/refs/tags/v2025.10.13.00...refs/tags/v2026.01.19.00

mvfst: fix postPatch for removed quic/dsr directory

mvfst: remove obsolete quic/dsr install (removed upstream in 2026.01.19.00)
---
 pkgs/by-name/mv/mvfst/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 65952f295588..faf37a234d90 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2025.10.13.00";
+  version = "2026.01.19.00";
 
   outputs = [
     "bin"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bsg+Zqv+aEDH6r6lZazCG25Wj2zG/VSgpmEOKrb44/k=";
+    hash = "sha256-K4rskeF66EHchsBj8wIP3BYBa7SvQ1ohnOV0HPu+y80=";
   };
 
   patches = [
@@ -95,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Make sure the libraries the `tperf` binary uses are installed.
     printf 'install(TARGETS mvfst_test_utils)\n' >> quic/common/test/CMakeLists.txt
-    printf 'install(TARGETS mvfst_dsr_backend)\n' >> quic/dsr/CMakeLists.txt
   '';
 
   disabledTests = [
