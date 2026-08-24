From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ixwebsocket: init at 12.0.1
Date: Mon, 24 Aug 2026 14:01:15 +0000
Message-ID: <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
In-Reply-To: <556081@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081/commits/fd7214086778ccf0c1a88ec5aa7322de20b49a0c
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ixwebsocket/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ix/ixwebsocket/package.nix

diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
new file mode 100644
index 000000000000..a7f0ce6f2a3e
--- /dev/null
+++ b/pkgs/by-name/ix/ixwebsocket/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  cmake,
+  zlib,
+  useTLS ? true,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ixwebsocket";
+  version = "12.0.1";
+  src = fetchFromGitHub {
+    owner = "machinezone";
+    repo = "IXWebSocket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2QWIpLVIs2vGuMEhewDyihYdDQBz7SsOtfZ6pE67j2Q=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+  ]
+  ++ lib.optional useTLS (lib.cmakeBool "USE_TLS" true);
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    zlib
+  ]
+  ++ lib.optional useTLS openssl;
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/machinezone/IXWebSocket";
+    description = "C++ library for WebSocket client and server development";
+    longDescription = ''
+      IXWebSocket is a C++ library for WebSocket client and server development. It has minimal dependencies (no boost), is very simple to use and support everything you'll likely need for websocket dev (SSL, deflate compression, compiles on most platforms, etc...).
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mysaa ];
+  };
+})
