From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newflasher: init at 59
Date: Fri, 13 Mar 2026 14:01:55 +0000
Message-ID: <499564.patch.736d31356978@nixpkgs.nixlore.dev>
In-Reply-To: <499564@nixpkgs.nixlore.dev>
References: <499564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499564/commits/736d313569786068bbcebd11a1cd058050af5500
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newflasher/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ne/newflasher/package.nix

diff --git a/pkgs/by-name/ne/newflasher/package.nix b/pkgs/by-name/ne/newflasher/package.nix
new file mode 100644
index 000000000000..e0d50484180b
--- /dev/null
+++ b/pkgs/by-name/ne/newflasher/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  expat,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "newflasher";
+  version = "59";
+
+  src = fetchFromGitHub {
+    owner = "munjeni";
+    repo = "newflasher";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-ulcHbSoMXnu0pauYUaZiTVvl5VtEYnYy3ljtZ0oEvGM=";
+  };
+
+  buildInputs = [
+    expat
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 newflasher $out/bin/newflasher
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Flash tool for new Sony flash tool protocol (Xperia XZ Premium and newer)";
+    homepage = "https://github.com/munjeni/newflasher";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
