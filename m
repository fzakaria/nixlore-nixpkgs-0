From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhttpd: init at 0-unstable-2025-12-24
Date: Fri, 12 Sep 2025 04:19:50 +0000
Message-ID: <442270.patch.edc7876daad0@nixpkgs.nixlore.dev>
In-Reply-To: <442270@nixpkgs.nixlore.dev>
References: <442270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442270/commits/edc7876daad048a83a4bed823ff84e75a48a70a5
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhttpd/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/uh/uhttpd/package.nix

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
new file mode 100644
index 000000000000..1326eb93aabf
--- /dev/null
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  pkg-config,
+  lua5_1,
+  json_c,
+  libubox-wolfssl,
+  ubus,
+  libxcrypt,
+  unstableGitUpdater,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uhttpd";
+  version = "0-unstable-2025-12-24";
+
+  src = fetchgit {
+    url = "https://git.openwrt.org/project/uhttpd.git";
+    rev = "506e24987b97fbc866005bfb71316bd63601a1ef";
+    hash = "sha256-x5hbbEcyxWhCjjqiHvAxvI1eHewqRlXuAGqXNw+c4sA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    lua5_1
+    json_c
+    libubox-wolfssl
+    ubus
+    libxcrypt
+  ];
+
+  cmakeFlags = [
+    "-DUCODE_SUPPORT=off"
+    "-DTLS_SUPPORT=on"
+    "-DLUA_SUPPORT=on"
+  ];
+
+  NIX_LDFLAGS = "-lcrypt";
+
+  postInstall = ''
+    wrapProgram $out/bin/uhttpd \
+      --prefix LD_LIBRARY_PATH : $out/lib/uhttpd
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    branch = "master";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Tiny HTTP server from OpenWrt project";
+    homepage = "https://openwrt.org/docs/guide-user/services/webserver/uhttpd";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.haylin ];
+    mainProgram = "uhttpd";
+  };
+})
