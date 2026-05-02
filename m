From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slsnif: fix build with gcc15
Date: Sat, 02 May 2026 22:31:47 +0000
Message-ID: <515984.patch.556965937e2d@nixpkgs.nixlore.dev>
In-Reply-To: <515984@nixpkgs.nixlore.dev>
References: <515984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515984/commits/556965937e2d9c48fc80a090d6f07e56de29ce0d
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slsnif/fix-gcc15.patch | 26 ++++++++++++++++++++++++++
 pkgs/by-name/sl/slsnif/package.nix     |  8 ++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/sl/slsnif/fix-gcc15.patch

diff --git a/pkgs/by-name/sl/slsnif/fix-gcc15.patch b/pkgs/by-name/sl/slsnif/fix-gcc15.patch
new file mode 100644
index 000000000000..d4f9cef54f57
--- /dev/null
+++ b/pkgs/by-name/sl/slsnif/fix-gcc15.patch
@@ -0,0 +1,26 @@
+diff --git a/src/rcfile.h b/src/rcfile.h
+index 0fcb4d8..84f77f2 100644
+--- a/src/rcfile.h
++++ b/src/rcfile.h
+@@ -24,7 +24,7 @@
+ 
+ typedef struct _rc_struct {
+     char *name;
+-    void (*fn)();
++    void (*fn)(tty_struct *, char *);
+ } rc_struct;
+ 
+ /* external functions */
+diff --git a/src/slsnif.c b/src/slsnif.c
+index 1341f59..e17f288 100644
+--- a/src/slsnif.c
++++ b/src/slsnif.c
+@@ -549,7 +549,7 @@ int main(int argc, char *argv[]) {
+         close(tty_data.portpipefd[1]);
+         signal(SIGINT, sigintC);
+         signal(SIGHUP, sighupC);
+-        pipeReader(&tty_data);
++        pipeReader();
+         break;
+     case -1:
+         /* fork() failed */
diff --git a/pkgs/by-name/sl/slsnif/package.nix b/pkgs/by-name/sl/slsnif/package.nix
index a15778e15b26..fe38d116ec04 100644
--- a/pkgs/by-name/sl/slsnif/package.nix
+++ b/pkgs/by-name/sl/slsnif/package.nix
@@ -13,6 +13,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0gn8c5hj8m3sywpwdgn6w5xl4rzsvg0z7d2w8dxi6p152j5b0pii";
   };
 
+  patches = [
+    ./fix-gcc15.patch
+  ];
+
+  configureFlags = [
+    "ac_cv_type_signal=void"
+  ];
+
   meta = {
     description = "Serial line sniffer";
     homepage = "http://slsnif.sourceforge.net/";
