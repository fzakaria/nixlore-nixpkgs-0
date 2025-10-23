From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jportaudio: init at 0.1.0-unstable-2023-07-05
Date: Thu, 23 Oct 2025 12:28:16 +0000
Message-ID: <454874.patch.dd1fd61cf4d1@nixpkgs.nixlore.dev>
In-Reply-To: <454874@nixpkgs.nixlore.dev>
References: <454874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454874/commits/dd1fd61cf4d1ed9925cf1c9bb7c193cd59802813
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/jp/jportaudio/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/jp/jportaudio/package.nix

diff --git a/pkgs/by-name/jp/jportaudio/package.nix b/pkgs/by-name/jp/jportaudio/package.nix
new file mode 100644
index 000000000000..bc06ddb828c1
--- /dev/null
+++ b/pkgs/by-name/jp/jportaudio/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  jdk,
+  portaudio,
+}:
+stdenv.mkDerivation {
+  pname = "jportaudio";
+  version = "0-unstable-2023-07-04";
+
+  src = fetchFromGitHub {
+    owner = "philburk";
+    repo = "portaudio-java";
+    rev = "2ec5cc47d6f8abe85ddb09c34e69342bfe72c60b";
+    hash = "sha256-t+Pqtgstd1uJjvD4GKomZHMeSECNLeQJOrz97o+lV2Q=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    jdk
+    portaudio
+  ];
+
+  postPatch = ''
+    # Remove when https://github.com/philburk/portaudio-java/pull/10 is merged
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  postInstall = ''
+    # Create symlink for compatiblity
+    find $out/lib -type f -name "libjportaudio_*.so" \
+      -exec ln -s {} $out/lib/libjportaudio.so \;
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    description = "Java binding for the PortAudio audio I/O library";
+    homepage = "https://github.com/philburk/portaudio-java";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+}
