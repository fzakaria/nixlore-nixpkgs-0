From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] avro-cpp: remove unused patches
Date: Sun, 08 Nov 2026 03:22:06 +0000
Message-ID: <584817.patch.908276982648@nixpkgs.nixlore.dev>
In-Reply-To: <584817@nixpkgs.nixlore.dev>
References: <584817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584817/commits/908276982648f7e5b893029e581287f065a73d82
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-get-rid-of-fmt-fetchcontent.patch    | 21 -------------------
 .../0002-fix-fmt-name-formatter.patch         | 11 ----------
 .../0003-fix-fmt-type-formatter.patch         | 11 ----------
 .../0004-remove-boost-system-component.patch  | 15 -------------
 4 files changed, 58 deletions(-)
 delete mode 100644 pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
 delete mode 100644 pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
 delete mode 100644 pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch
 delete mode 100644 pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch

diff --git a/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch b/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
deleted file mode 100644
index 09ff008d332c..000000000000
--- a/pkgs/by-name/av/avro-cpp/0001-get-rid-of-fmt-fetchcontent.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 19059a41b..6e3ae0ad7 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -82,15 +82,7 @@ endif ()
- find_package (Boost 1.38 REQUIRED
-     COMPONENTS filesystem iostreams program_options regex system)
- 
--include(FetchContent)
--FetchContent_Declare(
--        fmt
--        GIT_REPOSITORY  https://github.com/fmtlib/fmt.git
--        GIT_TAG         10.2.1
--        GIT_PROGRESS    TRUE
--        USES_TERMINAL_DOWNLOAD TRUE
--)
--FetchContent_MakeAvailable(fmt)
-+find_package(fmt REQUIRED)
- 
- find_package(Snappy)
- if (SNAPPY_FOUND)
diff --git a/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch b/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
deleted file mode 100644
index 9fc82840b61b..000000000000
--- a/pkgs/by-name/av/avro-cpp/0002-fix-fmt-name-formatter.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/include/avro/Node.hh b/include/avro/Node.hh
---- a/include/avro/Node.hh
-+++ b/include/avro/Node.hh
-@@ -219,7 +219,7 @@ template<>
- struct fmt::formatter<avro::Name> : fmt::formatter<std::string> {
-     template<typename FormatContext>
--    auto format(const avro::Name &n, FormatContext &ctx) {
-+    auto format(const avro::Name &n, FormatContext &ctx) const {
-         return fmt::formatter<std::string>::format(n.fullname(), ctx);
-     }
- };
\ No newline at end of file
diff --git a/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch b/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch
deleted file mode 100644
index cb13eb4cb915..000000000000
--- a/pkgs/by-name/av/avro-cpp/0003-fix-fmt-type-formatter.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/include/avro/Types.hh b/include/avro/Types.hh
---- a/include/avro/Types.hh
-+++ b/include/avro/Types.hh
-@@ -113,7 +113,7 @@ template<>
- struct fmt::formatter<avro::Type> : fmt::formatter<std::string> {
-     template<typename FormatContext>
--    auto format(avro::Type t, FormatContext &ctx) {
-+    auto format(avro::Type t, FormatContext &ctx) const {
-         return fmt::formatter<std::string>::format(avro::toString(t), ctx);
-     }
- };
\ No newline at end of file
diff --git a/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch b/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
deleted file mode 100644
index 1a816e8c7736..000000000000
--- a/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Remove boost_system component from find_package
-
-Boost 1.89.0 removed the separate boost_system compiled library.
-The boost::system headers are still available through the core Boost package.
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -79,7 +79,7 @@ endif ()
-
-
- find_package (Boost 1.38 REQUIRED
--    COMPONENTS filesystem iostreams program_options regex system)
-+    COMPONENTS filesystem iostreams program_options regex)
-
- include(FetchContent)
- FetchContent_Declare(
