From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflect-cpp: init at 0.25.0
Date: Wed, 14 Oct 2026 04:48:05 +0000
Message-ID: <573887.patch.46987eea57a6@nixpkgs.nixlore.dev>
In-Reply-To: <573887@nixpkgs.nixlore.dev>
References: <573887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573887/commits/46987eea57a6c84ed2e5f9ca80e28e9a5e37314d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reflect-cpp/package.nix | 96 +++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/re/reflect-cpp/package.nix

diff --git a/pkgs/by-name/re/reflect-cpp/package.nix b/pkgs/by-name/re/reflect-cpp/package.nix
new file mode 100644
index 000000000000..a40fe7c58a0c
--- /dev/null
+++ b/pkgs/by-name/re/reflect-cpp/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+
+  # nativeBuildInputs
+  cmake,
+
+  # buildInputs
+  tomlplusplus,
+  yaml-cpp,
+  pugixml,
+  msgpack-c,
+  avro-cpp,
+  capnproto,
+  libcbor,
+  flatbuffers,
+  arrow-cpp,
+  jsoncons,
+
+  # passthru
+  nix-update-script,
+
+  # flags
+  enableTOML ? false,
+  enableYAML ? false,
+  enableXML ? false,
+  enableMsgpack ? false,
+  enableAvro ? false,
+  enableBSON ? false,
+  enableCapnproto ? false,
+  enableCBOR ? false,
+  enableFlexbuffers ? false,
+  enableCSV ? false,
+  enableUBJSON ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reflect-cpp";
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    repo = "reflect-cpp";
+    owner = "getml";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ohj8Oue2Q/02r9hJmGw2bl6qW2xUsbjFJTquHG8JvcI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs =
+    (lib.optionals enableTOML tomlplusplus)
+    ++ (lib.optionals enableYAML yaml-cpp)
+    ++ (lib.optionals enableXML pugixml)
+    ++ (lib.optionals enableMsgpack msgpack-c)
+    ++ (lib.optionals enableAvro avro-cpp)
+    ++ (lib.optionals enableCapnproto capnproto)
+    ++ (lib.optionals enableCBOR libcbor)
+    ++ (lib.optionals enableFlexbuffers flatbuffers)
+    ++ (lib.optionals enableCSV arrow-cpp)
+    ++ (lib.optionals enableUBJSON jsoncons);
+
+  cmakeFlags = [
+    # Force this to false, because otherwise reflect-cpp tries
+    # to use VCPkg to pull in its build dependencies
+    (lib.cmakeBool "REFLECTCPP_USE_VCPKG" false)
+    (lib.cmakeBool "REFLECTCPP_TOML" enableTOML)
+    (lib.cmakeBool "REFLECTCPP_YAML" enableYAML)
+    (lib.cmakeBool "REFLECT_XML" enableXML)
+    (lib.cmakeBool "REFLECTCPP_MSGPACK" enableMsgpack)
+    (lib.cmakeBool "REFLECTCPP_AVRO" enableAvro)
+    (lib.cmakeBool "REFLECTCPP_BSON" enableBSON)
+    (lib.cmakeBool "REFLECTCPP_CAPNPROTO" enableCapnproto)
+    (lib.cmakeBool "REFLECTCPP_CBOR" enableCBOR)
+    (lib.cmakeBool "REFLECTCPP_FLEXBUFFERS" enableFlexbuffers)
+    (lib.cmakeBool "REFLECTCPP_CSV" enableCSV)
+    (lib.cmakeBool "REFLECTCPP_UBJSON" enableUBJSON)
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C++20 Library for fast serialization and deserialization.";
+    homepage = "http://rfl.getml.com/";
+    changelog = "https://github.com/getml/reflect-cpp/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.evanwporter ];
+    platforms = lib.platforms.all;
+  };
+})
