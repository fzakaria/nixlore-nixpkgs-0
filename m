From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] freebsd.zzz: init
Date: Fri, 06 Mar 2026 20:16:20 +0000
Message-ID: <497339.patch.a60bbb52909d@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/a60bbb52909d91fc32b9efa83dac654b49d283aa
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/zzz.nix | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/zzz.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zzz.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zzz.nix
new file mode 100644
index 000000000000..0236ce9957b0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zzz.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  mkDerivation,
+  acpi,
+  apm,
+  bin,
+  gnugrep,
+  sysctl,
+}:
+
+let
+  depsPath = lib.makeBinPath [
+    acpi
+    apm
+    bin
+    gnugrep
+    sysctl
+  ];
+in
+mkDerivation {
+  path = "usr.sbin/zzz";
+  postPatch = ''
+    sed -E -i -e "s|/bin/sh|${lib.getBin bin}/bin/sh|g" $BSDSRCDIR/usr.sbin/zzz/zzz.sh
+    sed -E -i -e "s|PATH=.*|PATH=${depsPath}|g" $BSDSRCDIR/usr.sbin/zzz/zzz.sh
+  '';
+}
