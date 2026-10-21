From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openbsd.passwd: add package
Date: Wed, 21 Oct 2026 21:48:09 +0000
Message-ID: <577039.patch.80ef145b5061@nixpkgs.nixlore.dev>
In-Reply-To: <577039@nixpkgs.nixlore.dev>
References: <577039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577039/commits/80ef145b50617efe06f8f77160f30bda6d609a45
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package OpenBSD passwd with its RPC and libutil dependencies.
Leave setuid permissions to system wrappers and package pwd_mkdb separately.

Assisted-by: Codex (gpt-6.1-sol)
---
 .../bsd/openbsd/pkgs/passwd/package.nix       | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
new file mode 100644
index 000000000000..2e8f2f30c37e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  mkDerivation,
+  librpcsvc,
+  libutil,
+}:
+mkDerivation {
+  path = "usr.bin/passwd";
+  extraPaths = [ "usr.bin/chpass" ];
+  buildInputs = [
+    librpcsvc
+    libutil
+  ];
+
+  # The system supplies setuid wrappers and pwd_mkdb is packaged separately.
+  postPatch = ''
+    sed -i -e '/^BINMODE=/d' -e '/^DPADD/d' $BSDSRCDIR/usr.bin/passwd/Makefile
+  '';
+
+  meta = {
+    description = "OpenBSD password-changing utility";
+    license = lib.licenses.bsd3;
+    mainProgram = "passwd";
+    platforms = lib.platforms.openbsd;
+  };
+}
