From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-webhook: init
Date: Wed, 22 Jul 2026 14:25:13 +0000
Message-ID: <544577.patch.679724645707@nixpkgs.nixlore.dev>
In-Reply-To: <544577@nixpkgs.nixlore.dev>
References: <544577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544577/commits/6797246457075ab20d19d74a6f2aaf86d32df88b
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/test-webhook/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/te/test-webhook/package.nix

diff --git a/pkgs/by-name/te/test-webhook/package.nix b/pkgs/by-name/te/test-webhook/package.nix
new file mode 100644
index 000000000000..ea6533244c16
--- /dev/null
+++ b/pkgs/by-name/te/test-webhook/package.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  runCommand,
+  magma,
+  cudaSupport,
+}:
+runCommand "test-webhook"
+  {
+    buildInputs = lib.optional cudaSupport magma;
+  }
+  ''
+    exit 1
+  ''
