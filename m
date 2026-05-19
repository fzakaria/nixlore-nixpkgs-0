From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openttd-openmsx: init at 0.4.2
Date: Tue, 19 May 2026 03:13:07 +0000
Message-ID: <521793.patch.83894694b7ae@nixpkgs.nixlore.dev>
In-Reply-To: <521793@nixpkgs.nixlore.dev>
References: <521793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521793/commits/83894694b7aedba0ee198b92854d31c15172763e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openttd-openmsx: init at 0.4.2

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/op/openttd/openmsx.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd/openmsx.nix

diff --git a/pkgs/by-name/op/openttd/openmsx.nix b/pkgs/by-name/op/openttd/openmsx.nix
new file mode 100644
index 000000000000..806c2b599f64
--- /dev/null
+++ b/pkgs/by-name/op/openttd/openmsx.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  openttd-nml,
+  python3,
+  coreutils,
+  gnutar,
+}:
+
+stdenv.mkDerivation {
+  pname = "openttd-openmsx";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenMSX";
+    tag = "0.4.2";
+    hash = "sha256-l5yD2+iTk/3xa5wBpg6SOY5sMUYpUnUtEaIOrKJqQio=";
+  };
+
+  nativeBuildInputs = [
+    openttd-nml
+    python3
+    coreutils
+    gnutar
+  ];
+
+  postPatch = ''
+    substituteInPlace scripts/md5list.py \
+      --replace-fail "md5call = [\"md5\", \"-r\"]" "md5call = [\"md5sum\"]"
+  '';
+
+  preBuild = ''
+    printf '0.4.2\t20210601\t0\t' > .ottdrev
+  '';
+
+  makeFlags = [
+    "bundle_tar"
+    "PYTHON=python3"
+    "MD5SUM=md5sum"
+    "CP_FLAGS=-rf"
+    "TAR=tar"
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp *.tar $out/
+  '';
+}
