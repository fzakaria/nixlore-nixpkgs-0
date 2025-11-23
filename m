From: "Dry-Leaf" <Dry-Leaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waifu2x-ncnn-vulkan init at 20250915
Date: Sun, 23 Nov 2025 08:37:15 +0000
Message-ID: <464203.patch.34e972717059@nixpkgs.nixlore.dev>
In-Reply-To: <464203@nixpkgs.nixlore.dev>
References: <464203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464203/commits/34e9727170597214e8613f51800ac8deaa60715e
X-GitHub-Login: Dry-Leaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/waifu2x-ncnn-vulkan/package.nix        | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix

diff --git a/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
new file mode 100644
index 000000000000..1480acbb7551
--- /dev/null
+++ b/pkgs/by-name/wa/waifu2x-ncnn-vulkan/package.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, cmake
+, glslang
+, vulkan-headers
+, vulkan-loader
+, ncnn
+, libwebp
+, libjpeg
+, libpng
+, zlib
+, makeWrapper
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "waifu2x-ncnn-vulkan";
+  version = "20250915";
+
+  src = fetchFromGitHub {
+    owner = "nihui";
+    repo = "waifu2x-ncnn-vulkan";
+    rev = "a86cfb043e6482b5f08778a114df9b5faf6e73b7";
+    hash = "sha256-ZW4g9cdOZQMBo+L+1lt6szsge3fWKKnD1+W9SV14Byc=";
+  };
+
+  nativeBuildInputs = [ cmake glslang vulkan-headers ];
+  buildInputs = [
+    libwebp
+    libjpeg
+    libpng
+    zlib
+    ncnn
+    vulkan-loader
+    makeWrapper
+  ];
+
+  postPatch = ''
+     substituteInPlace src/main.cpp \
+    --replace-fail 'PATHSTR("models' 'PATHSTR("${placeholder "out"}/share/models'
+  '';
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_NCNN=ON"
+    "-DUSE_SYSTEM_WEBP=ON"
+    "-DUSE_SYSTEM_JPEG=ON"
+    "-DUSE_SYSTEM_ZLIB=ON"
+    "-DUSE_SYSTEM_PNG=ON"
+  ];
+
+  preConfigure = ''
+    cd src
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/waifu2x-ncnn-vulkan
+    cp -r $src/models/* $out/share/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/waifu2x-ncnn-vulkan \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+  '';
+
+  meta = with lib; {
+    description = "ncnn implementation of waifu2x converter";
+    homepage = "https://github.com/nihui/waifu2x-ncnn-vulkan";
+    maintainers = with lib.maintainers; [ Dry-Leaf ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
