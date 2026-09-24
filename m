From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvino-genai: 2026.3.1.0 -> 2026.4.0.0
Date: Thu, 24 Sep 2026 12:11:50 +0000
Message-ID: <566491.patch.7e3035bbe4c9@nixpkgs.nixlore.dev>
In-Reply-To: <566491@nixpkgs.nixlore.dev>
References: <566491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566491/commits/7e3035bbe4c9bdc1a6ce0dcd8ba9a57a5a0e4e96
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.4.0.0
---
 ...ove-gguf-format-template-into-header.patch | 37 -------------------
 pkgs/by-name/op/openvino-genai/package.nix    | 19 +---------
 2 files changed, 2 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch

diff --git a/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch b/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch
deleted file mode 100644
index 075bab44213f..000000000000
--- a/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch
+++ /dev/null
@@ -1,37 +0,0 @@
---- a/src/cpp/src/gguf_utils/gguf.hpp
-+++ b/src/cpp/src/gguf_utils/gguf.hpp
-@@ -28,7 +28,12 @@
-                             std::unordered_map<std::string, gguf_tensor_type>>;
- 
- template <typename... Args>
--std::string format(std::string fmt, Args... args);
-+std::string format(std::string fmt, Args... args) {
-+    char buf[1000];
-+    int n = snprintf(buf, sizeof(buf), fmt.c_str(), args...);
-+    assert(n >= 0 && n < static_cast<int>(sizeof(buf)));
-+    return std::string(buf);
-+}
- 
- ov::Shape get_shape(const gguf_tensor& tensor);
- 
---- a/src/cpp/src/gguf_utils/gguf.cpp
-+++ b/src/cpp/src/gguf_utils/gguf.cpp
-@@ -13,18 +13,6 @@
- // https://github.com/antirez/gguf-tools/blob/af7d88d808a7608a33723fba067036202910acb3/gguflib.h#L102-L108
- constexpr int gguf_array_header_size = 12;
- 
--template <typename... Args>
--std::string format(std::string fmt, Args... args) {
--    size_t bufferSize = 1000;
--    char* buffer = new char[bufferSize];
--    int n = sprintf(buffer, fmt.c_str(), args...);
--    assert(n >= 0 && n < (int)bufferSize - 1);
--
--    std::string fmtStr(buffer);
--    delete[] buffer;
--    return fmtStr;
--}
--
- std::optional<uint32_t> dtype_to_gguf_tensor_type(const ov::element::Type& dtype) {
-     switch (dtype) {
-     case ov::element::f64:
diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 2f6a0c58c64b..d2dc39a3bcf7 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -55,7 +55,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.3.1.0";
+  version = "2026.4.0.0";
 
   __structuredAttrs = true;
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino.genai";
       tag = finalAttrs.version;
-      hash = "sha256-iZfsOyqtpPdJXhxxzA9m17y6+TViXCI1XK19BnDDdTY=";
+      hash = "sha256-sRJbnXF7/CaHx86+dbIDv9FC1GthMW58vstQ4elf16Q=";
     };
 
   outputs = [
@@ -92,21 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  patches = [
-    # gguf_utils' format() is a function template declared in gguf.hpp but
-    # defined in gguf.cpp, so instantiations from other TUs are unresolved at
-    # link time (surfaces as an ImportError on libopenvino_genai.so load).
-    # Move the definition into the header.
-    ./move-gguf-format-template-into-header.patch
-  ];
-
-  postPatch = ''
-    # pybind11 3.0 removed keep_alive support from def_property/def_readwrite.
-    # parsers is vector<shared_ptr<Parser>> so shared_ptr ref-counting is sufficient.
-    substituteInPlace src/python/py_generation_config.cpp \
-      --replace-fail ', py::keep_alive<1, 2>()' ""
-  '';
-
   cmakeFlags = [
     # Point cmake's FetchContent at pre-packaged nixpkgs sources so nothing is
     # downloaded at build time.
