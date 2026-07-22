From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartaros: init at 1.0.1
Date: Wed, 22 Jul 2026 13:23:33 +0000
Message-ID: <544554.patch.36d6d1dc01de@nixpkgs.nixlore.dev>
In-Reply-To: <544554@nixpkgs.nixlore.dev>
References: <544554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544554/commits/36d6d1dc01dead2ed9809105fa79b495c9b33fa8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartaros/package.nix | 114 +++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ta/tartaros/package.nix

diff --git a/pkgs/by-name/ta/tartaros/package.nix b/pkgs/by-name/ta/tartaros/package.nix
new file mode 100644
index 000000000000..d8bde38f2f75
--- /dev/null
+++ b/pkgs/by-name/ta/tartaros/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  arpa2cm,
+  arpa2common,
+  bison,
+  cacert,
+  libuuid,
+  cmake,
+  cyrus_sasl,
+  ctestCheckHook,
+  e2fsprogs,
+  flex,
+  freediameter,
+  gnutls,
+  json_c,
+  libev,
+  libkrb5,
+  libressl,
+  openssl,
+  pkg-config,
+  python3,
+  quick-sasl,
+  quickder,
+  quickmem,
+  unbound,
+  ragel,
+  nix-update-script,
+}:
+let
+  python-with-packages = python3.withPackages (
+    ps: with ps; [
+      asn1ate
+      colored
+      pyparsing
+      setuptools
+      six
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tartaros";
+  version = "1.0.1";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "tartaros";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TwSiVdg1fKRDft9bW/wOuuV9VigYtjrg5pWhcXi6jIg=";
+  };
+
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    # bison
+    # cacert
+    cmake
+    # cyrus_sasl
+    # ctestCheckHook
+    # flex
+    # freediameter
+    libkrb5
+    # openssl
+    pkg-config
+    python3
+    # unbound
+    ragel
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    cyrus_sasl
+    # e2fsprogs
+    # freediameter
+    # gnutls
+    # json_c
+    libev
+    # libkrb5
+    # libressl
+    libuuid
+    # python-with-packages
+    quick-sasl
+    quickder
+    quickmem
+    # unbound
+  ];
+
+  cmakeFlags = [
+    # (lib.cmakeFeature "freeDiameter_EXTENSION_DIR" "${placeholder "out"}/lib/freeDiameter")
+  ];
+
+  preBuild = ''
+    # patchShebangs test
+  '';
+
+  doCheck = true;
+
+  preCheck = ''
+    patchShebangs ../test
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Frontend for judgements about your identity, usually through challenge/response interactions, ending in an afterlife with varied rights";
+    homepage = "https://gitlab.com/arpa2/tartaros";
+    # NO license yet? license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
