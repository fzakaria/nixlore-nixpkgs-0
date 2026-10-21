From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openbsd.passwd: add package
Date: Wed, 21 Oct 2026 21:27:47 +0000
Message-ID: <577026.patch.3a09861dcd87@nixpkgs.nixlore.dev>
In-Reply-To: <577026@nixpkgs.nixlore.dev>
References: <577026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577026/commits/3a09861dcd8785f8f0e2993242fc37f09fee6698
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package OpenBSD passwd with its RPC and libutil dependencies.
Leave setuid permissions to system wrappers and package pwd_mkdb separately.

Assisted-by: Codex (gpt-6.1-sol)
---
 .../bsd/openbsd/pkgs/passwd/package.nix       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
new file mode 100644
index 000000000000..2443cf65c75f
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
@@ -0,0 +1,27 @@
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
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "passwd";
+    platforms = lib.platforms.openbsd;
+  };
+}
