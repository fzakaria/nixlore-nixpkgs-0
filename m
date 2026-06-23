From: "Theo" <theo.godin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashquote: init at 1.0.0
Date: Tue, 23 Jun 2026 13:48:08 +0000
Message-ID: <534593.patch.d67981b021c9@nixpkgs.nixlore.dev>
In-Reply-To: <534593@nixpkgs.nixlore.dev>
References: <534593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534593/commits/d67981b021c92fe1f9d40fa78f7c9861712d0973
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bq/bashquote/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/bq/bashquote/package.nix

diff --git a/pkgs/by-name/bq/bashquote/package.nix b/pkgs/by-name/bq/bashquote/package.nix
new file mode 100644
index 000000000000..33409fc009e3
--- /dev/null
+++ b/pkgs/by-name/bq/bashquote/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  ncurses,
+  gnugrep,
+  gawk,
+  gnused,
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "bashquote";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "harbiinger";
+    repo = "bashquote";
+    tag = version;
+    hash = "sha256-B3cnFairWgdQ6PmXVlEOhSA/nJGkIhv9/7/i6bKSzf4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/bashquote/quotes
+
+    cp -r quotes/* $out/share/bashquote/quotes/
+
+    cp bashquote $out/bin/bashquote
+    chmod +x $out/bin/bashquote
+
+    wrapProgram $out/bin/bashquote \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          ncurses
+          gnugrep
+          gawk
+          gnused
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    description = "Print a quote when you open a terminal";
+    mainProgram = "bashquote";
+    maitnainers = with maintainers; [ harbiinger ];
+    license = licenses.gpl3;
+  };
+
+}
+
