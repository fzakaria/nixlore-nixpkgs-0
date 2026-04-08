From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xendmail: init at 0.5.0
Date: Wed, 08 Apr 2026 16:04:25 +0000
Message-ID: <507982.patch.38a3f6fa39eb@nixpkgs.nixlore.dev>
In-Reply-To: <507982@nixpkgs.nixlore.dev>
References: <507982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507982/commits/38a3f6fa39eb04544ecd1d9af82622078c6cb562
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/xe/xendmail/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/xe/xendmail/package.nix

diff --git a/pkgs/by-name/xe/xendmail/package.nix b/pkgs/by-name/xe/xendmail/package.nix
new file mode 100644
index 000000000000..45bf415c1870
--- /dev/null
+++ b/pkgs/by-name/xe/xendmail/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromSourcehut,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xendmail";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "xendmail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oX5+4LDjDXaDIBZCARG9s9pMA9KDlDATB+dkhObMWpM=";
+  };
+
+  cargoHash = "sha256-iiq9T0S62/jDgSmg0d5g+wbn2kpWkjKX8EpSsYb9Jic=";
+
+  meta = {
+    description = "Sendmail drop-in replacement designed to be configured by individual system users";
+    homepage = "https://git.sr.ht/~whynothugo/xendmail";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      philocalyst
+    ];
+    mainProgram = "xendmail";
+  };
+})
