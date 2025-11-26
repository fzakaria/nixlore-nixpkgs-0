From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ulfius: init at 2.7.15
Date: Wed, 26 Nov 2025 14:37:42 +0000
Message-ID: <465275.patch.a94d5a50c9f8@nixpkgs.nixlore.dev>
In-Reply-To: <465275@nixpkgs.nixlore.dev>
References: <465275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465275/commits/a94d5a50c9f8066223898366eb8264293bec8c71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulfius/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ul/ulfius/package.nix

diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
new file mode 100644
index 000000000000..7b44f35fcdbe
--- /dev/null
+++ b/pkgs/by-name/ul/ulfius/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  gnutls,
+  jansson,
+  libmicrohttpd,
+  orcania,
+  yder,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ulfius";
+  version = "2.7.15";
+
+  src = fetchFromGitHub {
+    owner = "babelouest";
+    repo = "ulfius";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YvMhcobvTEm4LxhNxi1MJX8N7VAB3YOvp+LxioJrKHU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    curl
+    gnutls
+    jansson
+    libmicrohttpd
+    orcania
+    yder
+    zlib
+  ];
+
+  meta = {
+    description = "Web Framework to build REST APIs, Webservices or any HTTP endpoint in C language. Can stream large amount of data, integrate JSON data with Jansson, and create websocket services";
+    homepage = "https://github.com/babelouest/ulfius";
+    changelog = "https://github.com/babelouest/ulfius/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "uwsc";
+    platforms = lib.platforms.all;
+  };
+})
