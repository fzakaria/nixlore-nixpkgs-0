From: "Caroline Marceano" <CarolineMarceano@albassort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libriscv: init at unstable-2026-07-25
Date: Sat, 25 Jul 2026 03:41:39 +0000
Message-ID: <545477.patch.37f66e920968@nixpkgs.nixlore.dev>
In-Reply-To: <545477@nixpkgs.nixlore.dev>
References: <545477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545477/commits/37f66e9209683838c944a7f643f9f575a5d8b460
X-GitHub-Login: albassort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libriscv/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libriscv/package.nix

diff --git a/pkgs/by-name/li/libriscv/package.nix b/pkgs/by-name/li/libriscv/package.nix
new file mode 100644
index 000000000000..4c1cc74fb833
--- /dev/null
+++ b/pkgs/by-name/li/libriscv/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+}:
+let
+  tinycc = fetchFromGitHub {
+    owner = "fwsGonzo";
+    repo = "tinycc";
+    rev = "5f89cb5d2d62b614ecbef572e1dd66d25fe46647";
+    hash = "sha256-Y1JCceuDldBtqusNNFgPJOjbI0wHGggJUOU4JLHvFKU=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "libriscv";
+  version = "unstable-2026-07-25";
+
+  src = fetchFromGitHub {
+    owner = "libriscv";
+    repo = "libriscv";
+    rev = "ee8949358087e8f01e2c0fce97ace08f7bfc6655";
+    hash = "sha256-XzRpQ/6es69NM4UE3/kqDgAoDtCs5ImQBcWwmKvUbks=";
+    version = finalAttrs.version;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postPatch = ''
+    mkdir -p _deps/
+    cp -r ${tinycc} _deps/tinycc
+    chmod -R +w _deps/tinycc
+  '';
+
+  cmakeFlags = [
+    "-DFETCHCONTENT_SOURCE_DIR_TINYCC=../_deps/tinycc"
+  ];
+
+  meta = {
+    homepage = "https://github.com/libriscv/libriscv";
+    description = "The fastest RISC-V sandbox";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+})
