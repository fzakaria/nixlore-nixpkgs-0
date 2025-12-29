From: "Hawken Rives" <honk@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t2sz: init at 1.1.2
Date: Mon, 29 Dec 2025 06:15:22 +0000
Message-ID: <474976.patch.6e5343644c3a@nixpkgs.nixlore.dev>
In-Reply-To: <474976@nixpkgs.nixlore.dev>
References: <474976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474976/commits/6e5343644c3a239c14f3d737e9734362d4c50e94
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t2/t2sz/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/t2/t2sz/package.nix

diff --git a/pkgs/by-name/t2/t2sz/package.nix b/pkgs/by-name/t2/t2sz/package.nix
new file mode 100644
index 000000000000..67c6002f8c27
--- /dev/null
+++ b/pkgs/by-name/t2/t2sz/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "t2sz";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "martinellimarco";
+    repo = "t2sz";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RX652UNmPJog2n8onkPDD/uXfNASur/dD2F1lPHj1vE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  meta = {
+    description = "Compress files into seekable zstd, with special handling for tar archives";
+    longDescription = ''
+      t2sz compresses files into seekable zstd format by splitting them into multiple frames.
+      For tar archives, it compresses each file in the archive into an independent frame,
+      enabling fast seeking and extraction of individual files without decompressing the entire archive.
+    '';
+    homepage = "https://github.com/martinellimarco/t2sz";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hawkrives ];
+    mainProgram = "t2sz";
+    platforms = lib.platforms.unix;
+  };
+})
