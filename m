From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdsh: use configureFlags
Date: Sat, 10 Oct 2026 20:59:46 +0000
Message-ID: <572598.patch.a65d57e5ea0a@nixpkgs.nixlore.dev>
In-Reply-To: <572598@nixpkgs.nixlore.dev>
References: <572598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572598/commits/a65d57e5ea0ae372cc1b4e8fe3c866267b5ad930
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pdsh/default.nix | 28 ++++++++++++--------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
index b8bf8873a8ef..8e11f31f69f8 100644
--- a/pkgs/tools/networking/pdsh/default.nix
+++ b/pkgs/tools/networking/pdsh/default.nix
@@ -34,21 +34,19 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's/m4_esyscmd(\[git describe.*/[${finalAttrs.version}])/' configure.ac
   '';
 
-  preConfigure = ''
-    configureFlagsArray=(
-      "--infodir=$out/share/info"
-      "--mandir=$out/share/man"
-      "--with-machines=/etc/pdsh/machines"
-      ${if readline == null then "--without-readline" else "--with-readline"}
-      ${if ssh == null then "--without-ssh" else "--with-ssh"}
-      ${if rsh == false then "--without-rsh" else "--with-rsh"}
-      ${if slurmSupport then "--with-slurm" else "--without-slurm"}
-      "--with-dshgroups"
-      "--with-xcpu"
-      "--disable-debug"
-      '--with-rcmd-rank-list=ssh,krb4,exec,xcpu,rsh'
-    )
-  '';
+  configureFlags = [
+    "--infodir=$out/share/info"
+    "--mandir=$out/share/man"
+    "--with-machines=/etc/pdsh/machines"
+    (if readline == null then "--without-readline" else "--with-readline")
+    (if ssh == null then "--without-ssh" else "--with-ssh")
+    (if rsh == false then "--without-rsh" else "--with-rsh")
+    (if slurmSupport then "--with-slurm" else "--without-slurm")
+    "--with-dshgroups"
+    "--with-xcpu"
+    "--disable-debug"
+    "--with-rcmd-rank-list=ssh,krb4,exec,xcpu,rsh"
+  ];
 
   meta = {
     homepage = "https://github.com/chaos/pdsh";
