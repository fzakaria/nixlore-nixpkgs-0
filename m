From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updxy: init at 1.0-25.2
Date: Mon, 18 May 2026 14:47:48 +0000
Message-ID: <521609.patch.e0a4d296cd4a@nixpkgs.nixlore.dev>
In-Reply-To: <521609@nixpkgs.nixlore.dev>
References: <521609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521609/commits/e0a4d296cd4a45b1fcc08268dd70fd6dd63ab209
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udpxy/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ud/udpxy/package.nix

diff --git a/pkgs/by-name/ud/udpxy/package.nix b/pkgs/by-name/ud/udpxy/package.nix
new file mode 100644
index 000000000000..2ec717b25774
--- /dev/null
+++ b/pkgs/by-name/ud/udpxy/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gzip,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "udpxy";
+  version = "1.0-25.2";
+
+  src = fetchFromGitHub {
+    owner = "pcherenkov";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-v+w4Y6MyJqUrgwuYUYTZW0Zn1jhW4vEpgBEQyEjvkzg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/chipmunk";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ gzip ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # The project uses -Werror which causes build failures with newer GCC versions
+  # due to warnings about strncpy truncation and other modern warning checks
+  postPatch = ''
+    substituteInPlace Makefile --replace "-Werror" ""
+  '';
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "GZIP=${gzip}/bin/gzip"
+    "MANPAGE_DIR=$(out)/share/man/man1"
+  ];
+
+  # Upstream does not ship a test suite.
+  doCheck = false;
+
+  doInstallCheck = true;
+  # udpxy does not implement --version/--help. Any accepted option without
+  # a -p port makes it print the usage banner, which starts with
+  # "udpxy <version>".
+  versionCheckProgramArg = "-v";
+
+  meta = with lib; {
+    description = "Lightweight UDP-to-HTTP multicast traffic relay daemon";
+    homepage = "https://github.com/pcherenkov/udpxy";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    mainProgram = "udpxy";
+    maintainers = with maintainers; [ bachp ];
+  };
+})
