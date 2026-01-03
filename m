From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] radiotray-ng: 0.2.9 -> 0.2.10.1
Date: Sat, 03 Jan 2026 04:59:34 +0000
Message-ID: <476505.patch.92c4ae0761c9@nixpkgs.nixlore.dev>
In-Reply-To: <476505@nixpkgs.nixlore.dev>
References: <476505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476505/commits/92c4ae0761c955ea401fbb54c7b8f214ac4bac1d
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiotray-ng/package.nix       |  4 ++--
 pkgs/by-name/ra/radiotray-ng/tests-c++17.patch | 13 -------------
 2 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index 502dc55b0c2e..a41aa5ef4906 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -50,13 +50,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "radiotray-ng";
-  version = "0.2.9";
+  version = "0.2.10.1";
 
   src = fetchFromGitHub {
     owner = "ebruck";
     repo = "radiotray-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rRD/IfVnOxowr2mO2BB2hcHK5ByZSmTbcgYdULogYUs=";
+    hash = "sha256-GYSacYKS0az5sqPqZhnuTZOT9NSzW+P9o5r5p0RhTtI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch b/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
index 750c12f6d211..234de3ff40f7 100644
--- a/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
+++ b/pkgs/by-name/ra/radiotray-ng/tests-c++17.patch
@@ -10,16 +10,3 @@ index 58ab5c2..4f56a25 100644
  function(add_gmock_test target)
      add_executable(${target} ${ARGN})
      target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
-diff --git a/tests/bookmarks_test.cpp b/tests/bookmarks_test.cpp
-index 2d72356..97f898a 100644
---- a/tests/bookmarks_test.cpp
-+++ b/tests/bookmarks_test.cpp
-@@ -215,7 +215,7 @@ TEST(Bookmarks, test_that_stations_are_added_and_removed_from_a_group_and_moved)
- 	ASSERT_FALSE(bm[0].stations[0].notifications);
- 
- 	// vector only throws when using at()
--	EXPECT_THROW(bm[0].stations.at(100), std::out_of_range);
-+	EXPECT_THROW(static_cast<void>(bm[0].stations.at(100)), std::out_of_range);
- 	EXPECT_THROW(bm[1], std::out_of_range);
- }
- 
