From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] catcodex: init at 0-unstable-2024-01-01
Date: Tue, 19 May 2026 03:13:05 +0000
Message-ID: <521793.patch.cfecc2b023c0@nixpkgs.nixlore.dev>
In-Reply-To: <521793@nixpkgs.nixlore.dev>
References: <521793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521793/commits/cfecc2b023c04599a6beb48824c3ed8f6580f412
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

catcodex: init at 0-unstable-2024-01-01

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/op/openttd/catcodec.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd/catcodec.nix

diff --git a/pkgs/by-name/op/openttd/catcodec.nix b/pkgs/by-name/op/openttd/catcodec.nix
new file mode 100644
index 000000000000..2f3d3212fca6
--- /dev/null
+++ b/pkgs/by-name/op/openttd/catcodec.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "catcodec";
+  version = "0-unstable-2024-01-01";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "catcodec";
+    rev = "b8eb8f149520060b57433ab9d4b0703f905874a6";
+    hash = "sha256-6RJdhn45hq/wRGJ6m2r0aMLTnDxqP/J3Uv0+eH4Ni8E=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  preConfigure = ''
+    printf '1.0.0\t2024-01-01' > .version
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 catcodec $out/bin/
+  '';
+}
