From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdsh: migrate to by-name
Date: Sat, 07 Nov 2026 17:44:43 +0000
Message-ID: <584601.patch.83b24560ca22@nixpkgs.nixlore.dev>
In-Reply-To: <584601@nixpkgs.nixlore.dev>
References: <584601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584601/commits/83b24560ca2290b91c985c93d9c07bbcb083d28b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdsh/package.nix       | 67 ++++++++++++++++++++++++++
 pkgs/tools/networking/pdsh/default.nix | 67 --------------------------
 pkgs/top-level/all-packages.nix        |  5 --
 3 files changed, 67 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdsh/package.nix
 delete mode 100644 pkgs/tools/networking/pdsh/default.nix

diff --git a/pkgs/by-name/pd/pdsh/package.nix b/pkgs/by-name/pd/pdsh/package.nix
new file mode 100644
index 000000000000..4f86af518d50
--- /dev/null
+++ b/pkgs/by-name/pd/pdsh/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  perl,
+  readline,
+  rsh ? true,
+  openssh,
+  slurm,
+  slurmSupport ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdsh";
+  version = "2.36";
+
+  src = fetchurl {
+    url = "https://github.com/chaos/pdsh/releases/download/pdsh-${finalAttrs.version}/pdsh-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-pmEJXOUd1fsF45jPXQ4dYxVxI5WEQfbTUSvPGn0lxRc=";
+  };
+
+  buildInputs = [
+    perl
+    readline
+    openssh
+  ]
+  ++ (lib.optional slurmSupport slurm);
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  # Do not use git to derive a version.
+  postPatch = ''
+    sed -i 's/m4_esyscmd(\[git describe.*/[${finalAttrs.version}])/' configure.ac
+  '';
+
+  configureFlags = [
+    "--infodir=$out/share/info"
+    "--mandir=$out/share/man"
+    "--with-machines=/etc/pdsh/machines"
+    (if readline == null then "--without-readline" else "--with-readline")
+    (if openssh == null then "--without-ssh" else "--with-ssh")
+    (if rsh == false then "--without-rsh" else "--with-rsh")
+    (if slurmSupport then "--with-slurm" else "--without-slurm")
+    "--with-dshgroups"
+    "--with-xcpu"
+    "--disable-debug"
+    "--with-rcmd-rank-list=ssh,krb4,exec,xcpu,rsh"
+  ];
+
+  meta = {
+    homepage = "https://github.com/chaos/pdsh";
+    description = "High-performance, parallel remote shell utility";
+    license = lib.licenses.gpl2Plus;
+
+    longDescription = ''
+      Pdsh is a high-performance, parallel remote shell utility. It has
+      built-in, thread-safe clients for Berkeley and Kerberos V4 rsh and
+      can call SSH externally (though with reduced performance). Pdsh
+      uses a "sliding window" parallel algorithm to conserve socket
+      resources on the initiating node and to allow progress to continue
+      while timeouts occur on some connections.
+    '';
+
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
deleted file mode 100644
index 8e11f31f69f8..000000000000
--- a/pkgs/tools/networking/pdsh/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  perl,
-  readline,
-  rsh,
-  ssh,
-  slurm,
-  slurmSupport ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pdsh";
-  version = "2.36";
-
-  src = fetchurl {
-    url = "https://github.com/chaos/pdsh/releases/download/pdsh-${finalAttrs.version}/pdsh-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-pmEJXOUd1fsF45jPXQ4dYxVxI5WEQfbTUSvPGn0lxRc=";
-  };
-
-  buildInputs = [
-    perl
-    readline
-    ssh
-  ]
-  ++ (lib.optional slurmSupport slurm);
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  # Do not use git to derive a version.
-  postPatch = ''
-    sed -i 's/m4_esyscmd(\[git describe.*/[${finalAttrs.version}])/' configure.ac
-  '';
-
-  configureFlags = [
-    "--infodir=$out/share/info"
-    "--mandir=$out/share/man"
-    "--with-machines=/etc/pdsh/machines"
-    (if readline == null then "--without-readline" else "--with-readline")
-    (if ssh == null then "--without-ssh" else "--with-ssh")
-    (if rsh == false then "--without-rsh" else "--with-rsh")
-    (if slurmSupport then "--with-slurm" else "--without-slurm")
-    "--with-dshgroups"
-    "--with-xcpu"
-    "--disable-debug"
-    "--with-rcmd-rank-list=ssh,krb4,exec,xcpu,rsh"
-  ];
-
-  meta = {
-    homepage = "https://github.com/chaos/pdsh";
-    description = "High-performance, parallel remote shell utility";
-    license = lib.licenses.gpl2Plus;
-
-    longDescription = ''
-      Pdsh is a high-performance, parallel remote shell utility. It has
-      built-in, thread-safe clients for Berkeley and Kerberos V4 rsh and
-      can call SSH externally (though with reduced performance). Pdsh
-      uses a "sliding window" parallel algorithm to conserve socket
-      resources on the initiating node and to allow progress to continue
-      while timeouts occur on some connections.
-    '';
-
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1e7fa91635f..51e0193e04cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2556,11 +2556,6 @@ with pkgs;
 
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
-  pdsh = callPackage ../tools/networking/pdsh {
-    rsh = true; # enable internal rsh implementation
-    ssh = openssh;
-  };
-
   phosh-mobile-settings =
     callPackage ../applications/window-managers/phosh/phosh-mobile-settings.nix
       { };
