From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] freebsd.libnvmf: init
Date: Fri, 06 Mar 2026 20:16:30 +0000
Message-ID: <497339.patch.eb0481ea02b2@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/eb0481ea02b2f73d566c593954a2ab791d48c804
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/libnvmf.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libnvmf.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libnvmf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libnvmf.nix
new file mode 100644
index 000000000000..d52f05a5efc6
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libnvmf.nix
@@ -0,0 +1,21 @@
+{
+  mkDerivation,
+  libnv,
+}:
+mkDerivation {
+  path = "lib/libnvmf";
+  extraPaths = [
+    "sys/libkern"
+    "sys/dev/nvmf"
+  ];
+  buildInputs = [ libnv ];
+
+  postPatch = ''
+    sed -E -i -e '/INTERNALLIB/d' lib/libnvmf/Makefile
+  '';
+  postInstall = ''
+    ln -s libnvmf.a $out/lib/libnvmf_pie.a
+  '';
+
+  alwaysKeepStatic = true;
+}
