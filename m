From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ixwebsocket: init at 12.0.1
Date: Sun, 30 Aug 2026 00:17:55 +0000
Message-ID: <557853.patch.43f8d0e95b29@nixpkgs.nixlore.dev>
In-Reply-To: <557853@nixpkgs.nixlore.dev>
References: <557853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557853/commits/43f8d0e95b29e53cc3b11172bfc2c5eb6f5fc63b
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ixwebsocket/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ix/ixwebsocket/package.nix

diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
new file mode 100644
index 000000000000..da1c2ec8db62
--- /dev/null
+++ b/pkgs/by-name/ix/ixwebsocket/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ixwebsocket";
+  version = "12.0.1";
+
+  src = fetchFromGitHub {
+    owner = "machinezone";
+    repo = "IXWebSocket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2QWIpLVIs2vGuMEhewDyihYdDQBz7SsOtfZ6pE67j2Q=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ zlib ];
+
+  meta = {
+    description = "C++ library for WebSocket client and server development";
+    homepage = "https://github.com/machinezone/IXWebSocket";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd3;
+  };
+})
