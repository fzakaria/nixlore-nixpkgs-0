From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edn-c: init at 0-unstable-2026-12-04
Date: Sat, 05 Dec 2026 13:53:57 +0000
Message-ID: <597937.patch.91cd250e91aa@nixpkgs.nixlore.dev>
In-Reply-To: <597937@nixpkgs.nixlore.dev>
References: <597937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597937/commits/91cd250e91aaa5e463becd5e022cf473af57c571
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205135357._Z8t4gnt_LbxFwxtyhwxL5oOK8JIVIZaiuhKGQjYdsk@z>

Assisted-by: Big Pickle
---
 pkgs/by-name/ed/edn-c/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ed/edn-c/package.nix

diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
new file mode 100644
index 000000000000..9f2563704cfb
--- /dev/null
+++ b/pkgs/by-name/ed/edn-c/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  closureExtension ? true,
+  experimentalExtension ? false,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edn.c";
+  version = "0-unstable-2026-12-04";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DotFox";
+    repo = "edn.c";
+    rev = "3748ace57a6a883d6976988db7e95bebca615019";
+    hash = "sha256-l+iw+UdYpvHzxzJTqLyF9jski/j3fahof/rjJO4s/pQ=";
+  };
+
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LIBDIR=${placeholder "out"}/lib"
+    "INCLUDEDIR=${placeholder "dev"}/include"
+    "PKGCONFIGDIR=${placeholder "dev"}/lib/pkgconfig"
+  ]
+  ++ lib.optional closureExtension "CLOJURE_EXTENSION=1"
+  ++ lib.optional experimentalExtension "EXPERIMENTAL_EXTENSION=1";
+
+  # `all` builds libedn.a; `shared` builds libedn.so (so `all` isn’t “all”)
+  buildFlags = [
+    "all"
+    "shared"
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    install -m444 -Dt "$out/share/licenses/edn.c" LICENSE
+    # Manpages aren’t included & all docs are unfortunately living in one giant
+    # README
+    install -m444 -Dt "$doc/share/doc/edn.c" README.md
+  '';
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Fast, zero-copy EDN (Extensible Data Notation) reader and writer written in C11 with SIMD acceleration";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/DotFox/edn.c";
+    # Upstream says Windows is supported via CMake which we use GNU Make. I
+    # have no hardware to test that setup (& no interest in the effort
+    # required).
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "edn" ];
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
