From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.libbsddialog: init
Date: Sat, 20 Dec 2025 04:04:05 +0000
Message-ID: <472604.patch.ee10fb97d61c@nixpkgs.nixlore.dev>
In-Reply-To: <472604@nixpkgs.nixlore.dev>
References: <472604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472604/commits/ee10fb97d61cd0c2c138b2c90dc3bbf2c90c55e4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/libbsddialog.nix         | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libbsddialog.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libbsddialog.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libbsddialog.nix
new file mode 100644
index 000000000000..fede91206f34
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libbsddialog.nix
@@ -0,0 +1,26 @@
+{
+  mkDerivation,
+  libncurses,
+  libncurses-form,
+  libncurses-tinfo,
+}:
+mkDerivation {
+  path = "lib/libbsddialog";
+  extraPaths = [
+    "contrib/bsddialog"
+  ];
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+  buildInputs = [
+    libncurses
+    libncurses-form
+    libncurses-tinfo
+  ];
+  postFixup = ''
+    mv $out/include/private/bsddialog/* $out/include
+    rm -rf $out/include/private
+  '';
+}
