From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] srsran: pin standard version to c++17
Date: Wed, 29 Jul 2026 15:22:21 +0000
Message-ID: <547121.patch.8df090e0c047@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121/commits/8df090e0c0478ffaa7fe72eeade10b3e222d8c99
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the headers from UHD 4.10 require features introduced in C++17, and
srsRAN does not build with C++20 and above.
---
 pkgs/by-name/sr/srsran/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sr/srsran/package.nix b/pkgs/by-name/sr/srsran/package.nix
index 4940a6af54fc..f6e24eee669a 100644
--- a/pkgs/by-name/sr/srsran/package.nix
+++ b/pkgs/by-name/sr/srsran/package.nix
@@ -69,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_WERROR" false)
+    # The headers provided by UHD 4.10 use features introduced in C++17, and
+    # srsRAN does not build with higher standard versions such as C++20.
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
     (lib.cmakeBool "USE_LTE_RATES" enableLteRates)
     (lib.cmakeBool "ENABLE_AVX" enableAvx)
     (lib.cmakeBool "ENABLE_AVX2" enableAvx2)
