From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasl-xoauth2: init at 0.28
Date: Mon, 02 Nov 2026 23:35:27 +0000
Message-ID: <582467.patch.c95bcbdce41f@nixpkgs.nixlore.dev>
In-Reply-To: <582467@nixpkgs.nixlore.dev>
References: <582467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582467/commits/c95bcbdce41f2457e02413191e805234d2a0b56c
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasl-xoauth2/package.nix | 72 ++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/sa/sasl-xoauth2/package.nix

diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
new file mode 100644
index 000000000000..cfcc67a86f25
--- /dev/null
+++ b/pkgs/by-name/sa/sasl-xoauth2/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  pandoc,
+  curl,
+  jsoncpp,
+  cyrus_sasl,
+  argparse-manpage,
+  python3,
+  makeWrapper,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.msal
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sasl-xoauth2";
+  version = "0.28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tarickb";
+    repo = "sasl-xoauth2";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-u8bbaLHw/m7wWpzKmpSFMYHRCeigAiJ2EOUMaKsN1BQ=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DCMAKE_INSTALL_SYSCONFDIR=/etc"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'DESTINATION ''${CMAKE_INSTALL_SYSCONFDIR}' 'DESTINATION share/doc/sasl-xoauth2'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    pandoc
+    argparse-manpage
+    makeWrapper
+    pythonEnv
+  ];
+
+  buildInputs = [
+    curl
+    jsoncpp
+    cyrus_sasl
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/sasl-xoauth2-tool \
+      --prefix PYTHONPATH : "${pythonEnv}/${pythonEnv.python.sitePackages}"
+  '';
+
+  meta = {
+    description = "SASL plugin for XOAUTH2";
+    homepage = "https://github.com/tarickb/sasl-xoauth2";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dshatz ];
+    mainProgram = "sasl-xoauth2-tool";
+  };
+})
