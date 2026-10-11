From: "mike7d7" <mike7d7@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix undefined reference to boost::urls::grammar::detail::condition_cat
Date: Sun, 11 Oct 2026 17:53:57 +0000
Message-ID: <572905.patch.3251b2bd20c1@nixpkgs.nixlore.dev>
In-Reply-To: <572905@nixpkgs.nixlore.dev>
References: <572905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572905/commits/3251b2bd20c1ad90f661f2c1fd1483777d31b2fc
X-GitHub-Login: mike7d7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove boost version from comment

Co-authored-by: Guilhem Saurel <guilhem.saurel@laas.fr>
---
 pkgs/by-name/rs/rstudio/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index ca8198652273..27d7cb9e3c78 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -246,6 +246,13 @@ stdenv.mkDerivation (finalAttrs: {
     # set install path of freedesktop files
     substituteInPlace src/node/desktop/CMakeLists.txt \
       --replace-fail "/usr/share" "$out/share"
+
+    # Prevent Boost.URL linker error
+    substituteInPlace src/cpp/CMakeLists.txt \
+      --replace-fail 'C++17' 'C++20' \
+      --replace-fail 'c++17' 'c++20'
+    substituteInPlace cmake/compiler.cmake \
+      --replace-fail 'CMAKE_CXX_STANDARD 17' 'CMAKE_CXX_STANDARD 20'
   '';
 
   yarnOfflineCache = fetchYarnDeps {
