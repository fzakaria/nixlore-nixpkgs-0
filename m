From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-aws-lc-sys: init at 5.0.0
Date: Wed, 01 Jul 2026 00:22:07 +0000
Message-ID: <537243.patch.ee7675df4db9@nixpkgs.nixlore.dev>
In-Reply-To: <537243@nixpkgs.nixlore.dev>
References: <537243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537243/commits/ee7675df4db9c77b31360d2464a8df8e0f3c7c09
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-aws-lc-sys/package.nix   | 35 +++++++++++++++++++
 pkgs/by-name/ru/rust-aws-lc-sys/setup-hook.sh |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-aws-lc-sys/package.nix
 create mode 100644 pkgs/by-name/ru/rust-aws-lc-sys/setup-hook.sh

diff --git a/pkgs/by-name/ru/rust-aws-lc-sys/package.nix b/pkgs/by-name/ru/rust-aws-lc-sys/package.nix
new file mode 100644
index 000000000000..7d7ede1641ee
--- /dev/null
+++ b/pkgs/by-name/ru/rust-aws-lc-sys/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  writeText,
+  aws-lc,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit (aws-lc) version;
+  pname = "rust-aws-lc-sys";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    ln -s ${lib.getLib aws-lc}/lib $out/lib
+    ln -s ${lib.getDev aws-lc}/include $out/include
+    ln -s ${lib.getDev aws-lc}/share $out/share
+
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    inherit (aws-lc.meta) license platforms maintainers;
+    description = "Low-level bindings to the AWS-LC library for the Rust programming language";
+    homepage = "https://github.com/aws/aws-lc-rs";
+  };
+}
diff --git a/pkgs/by-name/ru/rust-aws-lc-sys/setup-hook.sh b/pkgs/by-name/ru/rust-aws-lc-sys/setup-hook.sh
new file mode 100644
index 000000000000..15fd303e2688
--- /dev/null
+++ b/pkgs/by-name/ru/rust-aws-lc-sys/setup-hook.sh
@@ -0,0 +1 @@
+export AWS_LC_SYS_SYSTEM_DIR="@out@"
