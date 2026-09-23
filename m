From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] minimal-bootstrap: header installation should not retain build-time bash and sed
Date: Wed, 23 Sep 2026 07:02:58 +0000
Message-ID: <566094.patch.005d5f2d18bb@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/005d5f2d18bb340b5f4d4380fe846e33969fdc2c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix  | 3 +++
 pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index 84429548ef45..d9d538af5ce1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -155,6 +155,9 @@ bash.runCommand "${pname}-${version}"
     # Install
     make -j $NIX_BUILD_CORES install-strip
 
+    # Header installation tools retain build-time bash and sed unnecessarily.
+    rm -rf $out/libexec/gcc/*/*/install-tools $out/lib/gcc/*/*/install-tools
+
     # libstdc++ gdb pretty-printers + man pages are unused downstream.
     rm -rf $out/share/gcc-*/python $out/share/man $out/share/info
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index 0489f9ceb125..54416459f508 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -154,6 +154,9 @@ bash.runCommand "${pname}-${version}"
     # Install
     make -j $NIX_BUILD_CORES install-strip
 
+    # Header installation tools retain build-time bash and sed unnecessarily.
+    rm -rf $out/libexec/gcc/*/*/install-tools $out/lib/gcc/*/*/install-tools
+
     # libstdc++ gdb pretty-printers + man pages are unused downstream.
     rm -rf $out/share/gcc-*/python $out/share/man $out/share/info
 
