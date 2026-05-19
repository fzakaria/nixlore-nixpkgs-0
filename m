From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] d0-blind-id: init at 0.8.6
Date: Tue, 19 May 2026 00:36:22 +0000
Message-ID: <521771.patch.fea2be0a7f75@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771/commits/fea2be0a7f750d6cea29a50ff98c41c556e280fa
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d0-blind-id: init at 0.8.6

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/d0/d0-blind-id/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/d0/d0-blind-id/package.nix

diff --git a/pkgs/by-name/d0/d0-blind-id/package.nix b/pkgs/by-name/d0/d0-blind-id/package.nix
new file mode 100644
index 000000000000..1c3530cbf94c
--- /dev/null
+++ b/pkgs/by-name/d0/d0-blind-id/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  gmp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "d0-blind-id";
+  version = "0.8.6";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "xonotic";
+    repo = "d0_blind_id";
+    tag = "xonotic-v${finalAttrs.version}";
+    hash = "sha256-ERiZZ32GMoLt0Fkp0yAhhW91tvXyjFlK3BlLaOl+HtM=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ gmp ];
+
+  configureFlags = [
+    "--enable-static"
+    "--enable-shared"
+  ];
+
+  meta = {
+    description = "Cryptographic library for identification using Schnorr Identification scheme and Blind RSA";
+    homepage = "https://gitlab.com/xonotic/d0_blind_id";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      zalakain
+      philocalyst
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
