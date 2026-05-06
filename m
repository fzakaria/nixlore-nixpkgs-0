From: "jagadam97" <dineshjagadam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/38] avro-cpp: build failure due to boost 1.89
Date: Wed, 06 May 2026 22:23:01 +0000
Message-ID: <517462.patch.a13f28b2f023@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/a13f28b2f023661b767d061c0da5a308c4734983
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0004-remove-boost-system-component.patch      | 15 +++++++++++++++
 pkgs/by-name/av/avro-cpp/package.nix              |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch

diff --git a/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch b/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
new file mode 100644
index 000000000000..1a816e8c7736
--- /dev/null
+++ b/pkgs/by-name/av/avro-cpp/0004-remove-boost-system-component.patch
@@ -0,0 +1,15 @@
+Remove boost_system component from find_package
+
+Boost 1.89.0 removed the separate boost_system compiled library.
+The boost::system headers are still available through the core Boost package.
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -79,7 +79,7 @@ endif ()
+
+
+ find_package (Boost 1.38 REQUIRED
+-    COMPONENTS filesystem iostreams program_options regex system)
++    COMPONENTS filesystem iostreams program_options regex)
+
+ include(FetchContent)
+ FetchContent_Declare(
diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index 9a2a7990b0c1..10d576356304 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-get-rid-of-fmt-fetchcontent.patch
     ./0002-fix-fmt-name-formatter.patch
     ./0003-fix-fmt-type-formatter.patch
+    ./0004-remove-boost-system-component.patch
   ];
 
   nativeBuildInputs = [
