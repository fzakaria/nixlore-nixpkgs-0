From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-insults: init at 0.2.2-unstable-2025-12-19
Date: Fri, 19 Dec 2025 14:32:36 +0000
Message-ID: <472403.patch.54c0047b5d4c@nixpkgs.nixlore.dev>
In-Reply-To: <472403@nixpkgs.nixlore.dev>
References: <472403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472403/commits/54c0047b5d4c908a40712660dfac451d22cdcc8d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam-insults/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam-insults/package.nix

diff --git a/pkgs/by-name/pa/pam-insults/package.nix b/pkgs/by-name/pa/pam-insults/package.nix
new file mode 100644
index 000000000000..c3f471d1af3b
--- /dev/null
+++ b/pkgs/by-name/pa/pam-insults/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  asciidoctor,
+  gzip,
+  pam,
+  gettext,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pam-insults";
+  version = "0.2.2-unstable-2025-12-19";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cgoesche";
+    repo = "pam-insults";
+    rev = "2d13ef89640eb57b5e6a64eea080e57d9d936738";
+    hash = "sha256-VbEJCO7lvTDKvGpTXQrpgeWEpZE4CMdwaRSuv5shsbw=";
+  };
+
+  nativeBuildInputs = [
+    asciidoctor
+    gzip
+  ];
+
+  buildInputs = [
+    pam
+    gettext
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "sudo " "" \
+      --replace-fail "mandb" ""
+  '';
+
+  makeFlags = [
+    "PAM_MODULES_DIR=$(out)/lib/security"
+    "MAN_DATABASE=$(out)/share/man/man8"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/lib/security $out/share/man/man8
+  '';
+
+  meta = {
+    description = "PAM module that will print an insult to stderr";
+    homepage = "https://github.com/cgoesche/pam-insults";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.DieracDelta ];
+  };
+})
