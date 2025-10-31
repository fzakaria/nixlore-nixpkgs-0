From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.buildRedist: do not require `config.cudaSupport` to be enabled
Date: Fri, 31 Oct 2025 12:08:06 +0000
Message-ID: <457220.patch.d819624fa370@nixpkgs.nixlore.dev>
In-Reply-To: <457220@nixpkgs.nixlore.dev>
References: <457220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457220/commits/d819624fa370bab187e1e0528bcca6fba2bcec92
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/buildRedist/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index 0317d85c9b22..421432c6dc87 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -375,10 +375,6 @@ extendMkDerivation {
         # a package is missing and is required for the build -- that should go in platformAssertions,
         # because attempts to access attributes on the package will cause evaluation errors.
         brokenAssertions = [
-          {
-            message = "CUDA support is enabled by config.cudaSupport";
-            assertion = config.cudaSupport;
-          }
           {
             message = "lib output precedes static output";
             assertion =
