From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd: fix libexec path inconsistency
Date: Wed, 25 Mar 2026 00:23:00 +0000
Message-ID: <503201.patch.8bc3d8415a2a@nixpkgs.nixlore.dev>
In-Reply-To: <503201@nixpkgs.nixlore.dev>
References: <503201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503201/commits/8bc3d8415a2a3bf5f670a9e4cd79cefe1db2adda
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd/libexec_path.diff | 12 ++++++++++++
 pkgs/by-name/op/opensmtpd/package.nix       |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/op/opensmtpd/libexec_path.diff

diff --git a/pkgs/by-name/op/opensmtpd/libexec_path.diff b/pkgs/by-name/op/opensmtpd/libexec_path.diff
new file mode 100644
index 000000000000..8d7f37f5585a
--- /dev/null
+++ b/pkgs/by-name/op/opensmtpd/libexec_path.diff
@@ -0,0 +1,12 @@
+diff --git a/configure.ac b/configure.ac
+index 2c78868c..4b29744d 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -70,6 +70,7 @@ AS_CASE(["$host"],
+ 			supported by bsd-setproctitle.c])
+ ],
+ 	[*-*-linux* | *-gnu* | *-k*bsd*-gnu*], [
++		pkglibexecdir="$libexecdir/smtpd"
+ 		use_pie=auto
+ 		AC_DEFINE([SPT_TYPE], [SPT_REUSEARGV])
+ ],
diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
index 6bb0ea028df0..5703a248b625 100644
--- a/pkgs/by-name/op/opensmtpd/package.nix
+++ b/pkgs/by-name/op/opensmtpd/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
     ./offline.patch
+    ./libexec_path.diff
   ];
 
   postPatch = ''
