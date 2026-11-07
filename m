From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: enable structuredAttrs
Date: Sat, 07 Nov 2026 13:07:56 +0000
Message-ID: <584474.patch.fda21384523e@nixpkgs.nixlore.dev>
In-Reply-To: <584474@nixpkgs.nixlore.dev>
References: <584474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584474/commits/fda21384523e0c997ef977492243a761900b2f3b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pueue/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pueue/package.nix b/pkgs/by-name/pu/pueue/package.nix
index 7a0975e5e862..4f5249b281ab 100644
--- a/pkgs/by-name/pu/pueue/package.nix
+++ b/pkgs/by-name/pu/pueue/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pueue";
   version = "4.0.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Nukesor";
     repo = "pueue";
@@ -32,7 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    "--test client_tests"
+    "--test"
+    "client_tests"
     "--skip=test_single_huge_payload"
     "--skip=test_create_unix_socket"
   ];
