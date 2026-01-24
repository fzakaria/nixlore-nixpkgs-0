From: "zhaochanglong" <changlong.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onscripter-yuri: init at 0.7.6beta2
Date: Sat, 24 Jan 2026 14:32:59 +0000
Message-ID: <483375.patch.5dee5d5c1537@nixpkgs.nixlore.dev>
In-Reply-To: <483375@nixpkgs.nixlore.dev>
References: <483375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483375/commits/5dee5d5c15372ce038ab26edf42d5a8eebf1d65c
X-GitHub-Login: itsmyowninvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onscripter-yuri/package.nix | 57 +++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/on/onscripter-yuri/package.nix

diff --git a/pkgs/by-name/on/onscripter-yuri/package.nix b/pkgs/by-name/on/onscripter-yuri/package.nix
new file mode 100644
index 000000000000..06828be296a3
--- /dev/null
+++ b/pkgs/by-name/on/onscripter-yuri/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  SDL2_mixer,
+  lua,
+  bzip2,
+  libjpeg,
+  libogg,
+  libvorbis,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "onscripter-yuri";
+  version = "0.7.6beta2";
+
+  src = fetchFromGitHub {
+    owner = "YuriSizuku";
+    repo = "OnscripterYuri";
+    rev = "v${version}";
+    hash = "sha256-NKB11h/s9ZX9HvhPaCK2qZenB8df2sEprGKb1DGNvOg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_ttf
+    SDL2_mixer
+    lua
+    bzip2
+    libjpeg
+    libogg
+    libvorbis
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  meta = with lib; {
+    description = "An enhancement ONScripter project porting to many platforms, especially web";
+    homepage = "https://github.com/YuriSizuku/OnscripterYuri";
+    license = licenses.gpl2Only;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
