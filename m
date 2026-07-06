From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] leetcode-cli: use fetchFromGitHub
Date: Mon, 06 Jul 2026 09:11:55 +0000
Message-ID: <538915.patch.52fe72d2576c@nixpkgs.nixlore.dev>
In-Reply-To: <538915@nixpkgs.nixlore.dev>
References: <538915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538915/commits/52fe72d2576cab657bd96c95cbd341ce9a7c998a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/leetcode-cli/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
index 0e111b922c04..6802aa2354b1 100644
--- a/pkgs/by-name/le/leetcode-cli/package.nix
+++ b/pkgs/by-name/le/leetcode-cli/package.nix
@@ -1,6 +1,6 @@
 {
   dbus,
-  fetchCrate,
+  fetchFromGitHub,
   installShellFiles,
   lib,
   nix-update-script,
@@ -16,9 +16,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leetcode-cli";
   version = "0.5.0";
 
-  src = fetchCrate {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-EafEz5MhY9f56N1LCPaW+ktYrV01r9vHCbublDnfAKg=";
+  src = fetchFromGitHub {
+    owner = "clearloop";
+    repo = "leetcode-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h3mCZzif+Uzv3bsEb9I24txrx1BHkc5I86gWcwDHsOc=";
   };
 
   cargoHash = "sha256-8bHpNckEsJ4VWlmEaDTeMW+Txi9SQh30lK5CKKperC8=";
