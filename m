From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] freebsd.libc-conf: init
Date: Fri, 06 Mar 2026 20:16:13 +0000
Message-ID: <497339.patch.9b1131ee607b@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/9b1131ee607b39ba8ec51f5a9f81a7826dfab320
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/libc-conf.nix            | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libc-conf.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libc-conf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libc-conf.nix
new file mode 100644
index 000000000000..8df461f2d9ad
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libc-conf.nix
@@ -0,0 +1,19 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libc";
+  extraPaths = [
+    "lib/libc_nonshared"
+    "lib/libsys"
+    "sys/sys"
+  ];
+
+  postPatch = ''
+    sed -E -i -e '/afterinstallconfig/d' -e '/master.passwd/d' "lib/libc/gen/Makefile.inc"
+  '';
+
+  dontBuild = true;
+  installTargets = [ "installconfig" ];
+  MK_TESTS = "no";
+}
