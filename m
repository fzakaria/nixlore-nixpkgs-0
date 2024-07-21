From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] geoarrow-c: init at 0.1.2
Date: Sun, 21 Jul 2024 04:47:07 +0000
Message-ID: <328819.patch.fadc6944c991@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/fadc6944c9914d0d7c331cf136692ab45e9d6e6f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix
---
 pkgs/by-name/ge/geoarrow-c/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ge/geoarrow-c/package.nix

diff --git a/pkgs/by-name/ge/geoarrow-c/package.nix b/pkgs/by-name/ge/geoarrow-c/package.nix
new file mode 100644
index 000000000000..b63803d37b87
--- /dev/null
+++ b/pkgs/by-name/ge/geoarrow-c/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geoarrow-c";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "geoarrow";
+    repo = "geoarrow-c";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-uEB+D3HhrjnCgExhguZkmvYzULWo5gAWxXeIGQOssqo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    homepage = "https://geoarrow.org/geoarrow-c";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
