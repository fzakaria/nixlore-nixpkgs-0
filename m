From: "Conor" <conorbhoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdave: init at 1.1.1
Date: Sun, 10 May 2026 19:33:53 +0000
Message-ID: <518817.patch.173cdefa1b5e@nixpkgs.nixlore.dev>
In-Reply-To: <518817@nixpkgs.nixlore.dev>
References: <518817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518817/commits/173cdefa1b5e19a108d51eaba6836c177f3c1457
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdave/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/li/libdave/package.nix

diff --git a/pkgs/by-name/li/libdave/package.nix b/pkgs/by-name/li/libdave/package.nix
new file mode 100644
index 000000000000..392400bf644e
--- /dev/null
+++ b/pkgs/by-name/li/libdave/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  mlspp,
+  nlohmann_json,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdave";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "discord";
+    repo = "libdave";
+    tag = "v${finalAttrs.version}/cpp";
+    hash = "sha256-TuTYVK1jZ/2ZmdMNI9gGg+czWaJJlIwYUGnHZcxqksk=";
+  };
+
+  strictDeps = true;
+
+  # src contains both the JavaScript and C++ library, so build the C++ library
+  sourceRoot = "source/cpp";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    mlspp
+    openssl
+    nlohmann_json
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DPERSISTENT_KEYS=OFF"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/pkgconfig
+    cat > $out/lib/pkgconfig/libdave.pc <<EOF
+    prefix=$out
+    libdir=\''${prefix}/lib
+    includedir=\''${prefix}/include
+    Name: libdave
+    Description: Discord DAVE library
+    Version: ${finalAttrs.version}
+    Requires: openssl
+    Libs: -L\''${libdir} -ldave
+    Cflags: -I\''${includedir}
+    EOF
+  '';
+
+  meta = {
+    description = "Discord's End-to-End Audio Visual Encryption (DAVE) library";
+    homepage = "https://github.com/discord/libdave";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ choco98 ];
+    platforms = lib.platforms.linux;
+  };
+})
