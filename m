From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcorrect: init at 0-unstable-2018-10-10
Date: Tue, 11 Nov 2025 14:56:40 +0000
Message-ID: <460681.patch.6ca7438ba4b5@nixpkgs.nixlore.dev>
In-Reply-To: <460681@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681/commits/6ca7438ba4b5ab77f15a5999df421985b9484fc5
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Noderyos <vincent.bsod@gmail.com>
---
 pkgs/by-name/li/libcorrect/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/libcorrect/package.nix

diff --git a/pkgs/by-name/li/libcorrect/package.nix b/pkgs/by-name/li/libcorrect/package.nix
new file mode 100644
index 000000000000..abbd82b767c9
--- /dev/null
+++ b/pkgs/by-name/li/libcorrect/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libcorrect";
+  version = "0-unstable-2018-10-10";
+
+  src = fetchFromGitHub {
+    owner = "quiet";
+    repo = "libcorrect";
+    rev = "f5a28c74fba7a99736fe49d3a5243eca29517ae9";
+    hash = "sha256-78OgoQFVcBWAqOSfYnygzryxfGwbdWbudl3MUDqaiWE=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "C library for Convolutional codes and Reed-Solomon";
+    homepage = "https://github.com/quiet/libcorrect";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ noderyos ];
+  };
+})
