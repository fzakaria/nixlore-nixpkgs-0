From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openttd-opengfx: init at 8.0
Date: Tue, 19 May 2026 03:13:06 +0000
Message-ID: <521793.patch.97bf96ecf88b@nixpkgs.nixlore.dev>
In-Reply-To: <521793@nixpkgs.nixlore.dev>
References: <521793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521793/commits/97bf96ecf88b58dfc7475ba9e8de38bfd7bd88c7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openttd-opengfx: init at 8.0

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/op/openttd/opengfx.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd/opengfx.nix

diff --git a/pkgs/by-name/op/openttd/opengfx.nix b/pkgs/by-name/op/openttd/opengfx.nix
new file mode 100644
index 000000000000..2bad2e8ea284
--- /dev/null
+++ b/pkgs/by-name/op/openttd/opengfx.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  openttd-nml,
+  openttd-grfcodec,
+  python3,
+  coreutils,
+  gnutar,
+}:
+
+stdenv.mkDerivation {
+  pname = "openttd-opengfx";
+  version = "8.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenGFX";
+    tag = "8.0";
+    hash = "sha256-5kM+MlI+9xXX0igK6bywU1ebINjzUpvZwMes5/LqfmY=";
+  };
+
+  nativeBuildInputs = [
+    openttd-nml
+    openttd-grfcodec
+    python3
+    coreutils
+    gnutar
+  ];
+
+  preBuild = ''
+    printf '8.0\t20230404\t0\t' > .ottdrev
+  '';
+
+  makeFlags = [
+    "bundle_tar"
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
