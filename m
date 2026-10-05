From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] testers.hasCmakeConfigModules: default to meta.cmakeConfigModules
Date: Mon, 05 Oct 2026 16:28:39 +0000
Message-ID: <570565.patch.2aa1ea534672@nixpkgs.nixlore.dev>
In-Reply-To: <570565@nixpkgs.nixlore.dev>
References: <570565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570565/commits/2aa1ea5346723a0ded4260cc6393cac31f475811
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding feature parity with testers.hasPkgConfigModules

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/testers/hasCmakeConfigModules/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasCmakeConfigModules/tester.nix b/pkgs/build-support/testers/hasCmakeConfigModules/tester.nix
index 103794b13f6c..ecc62884c5b3 100644
--- a/pkgs/build-support/testers/hasCmakeConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasCmakeConfigModules/tester.nix
@@ -8,7 +8,7 @@
 # Tester arguments
 {
   package,
-  moduleNames,
+  moduleNames ? package.meta.cmakeConfigModules,
   # Extra nativeBuildInputs needed to pass the cmake find_package test, e.g. pkg-config.
   nativeBuildInputs ? [ ],
   # buildInputs is used to help pass the cmake find_package test.
