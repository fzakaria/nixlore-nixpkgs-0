From: "zazedd" <leomendesantos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kelbt: init at 0.16
Date: Wed, 16 Sep 2026 14:05:20 +0000
Message-ID: <563910.patch.9726ef6b61a8@nixpkgs.nixlore.dev>
In-Reply-To: <563910@nixpkgs.nixlore.dev>
References: <563910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563910/commits/9726ef6b61a81857401848d4bafa9283c95bae9a
X-GitHub-Login: zazedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kelbt/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ke/kelbt/package.nix

diff --git a/pkgs/by-name/ke/kelbt/package.nix b/pkgs/by-name/ke/kelbt/package.nix
new file mode 100644
index 000000000000..13a779f2dd1e
--- /dev/null
+++ b/pkgs/by-name/ke/kelbt/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kelbt";
+  version = "0.16";
+
+  src = fetchurl {
+    url = "https://www.colm.net/files/kelbt/kelbt-${version}.tar.gz";
+    hash = "sha256-JSVmsXABsIKtA7jrWuDN6UKbZhR4tgXsAYhAy6eixLM=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/klparse.cpp \
+      --replace-fail "char Parser_indicies[]" "signed char Parser_indicies[]"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Backtracking LR parser generator";
+    homepage = "https://www.colm.net/open-source/kelbt/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "kelbt";
+  };
+}
