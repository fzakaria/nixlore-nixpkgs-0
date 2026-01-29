From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qdb: init at 1.2
Date: Thu, 29 Jan 2026 19:22:09 +0000
Message-ID: <485117.patch.93ae4b5b13db@nixpkgs.nixlore.dev>
In-Reply-To: <485117@nixpkgs.nixlore.dev>
References: <485117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485117/commits/93ae4b5b13db4e4f60049d0b81468726fbb8b86d
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a lack of C brainfuck interpreters in nixpkgs, this is
a simple, yet working one

This software hasn't been updated in at least 5 years, but it doesn't
have to be, as it's feature complete.
---
 pkgs/by-name/qd/qdb/package.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/qd/qdb/package.nix

diff --git a/pkgs/by-name/qd/qdb/package.nix b/pkgs/by-name/qd/qdb/package.nix
new file mode 100644
index 000000000000..f056a6697abf
--- /dev/null
+++ b/pkgs/by-name/qd/qdb/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "qdb";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://brainfuck.org/qdb.c";
+    hash = "sha256-5GPsZ2F7bNxoCzWGbh2Xg/H+e3IcsVpQ1UtSD3yHTMw=";
+  };
+  unpackPhase = "cp $src qdb.c";
+
+  buildPhase = ''
+    cc qdb.c -o qdb
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp qdb $out/bin/
+  '';
+
+  meta = {
+    description = "Quick and dirty brainfuck interpreter";
+    mainProgram = "qdb";
+
+    # Make any use you like of this software. I can't stop you anyway. :)
+    license = lib.licenses.publicDomain;
+  };
+}
