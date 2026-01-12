From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix pac support
Date: Mon, 12 Jan 2026 17:03:58 +0000
Message-ID: <479424.patch.d2b6eb717c85@nixpkgs.nixlore.dev>
In-Reply-To: <479424@nixpkgs.nixlore.dev>
References: <479424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479424/commits/d2b6eb717c85dc950d566c4440be304f1146b315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20cf8267faf5e7c4ce568e203f99050338a873cc)
---
 pkgs/os-specific/linux/sssd/default.nix            |  3 +++
 .../linux/sssd/fix-kerberos-version.patch          | 14 ++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/linux/sssd/fix-kerberos-version.patch

diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index af643a8b6a67..0be797d4a367 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -74,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Fix Kerberos Support version for PAC responder
+    ./fix-kerberos-version.patch
+
     (replaceVars ./fix-ldb-modules-path.patch {
       inherit ldb;
       out = null; # will be replaced in postPatch https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384899857
diff --git a/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch b/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
new file mode 100644
index 000000000000..3634f96a0f4a
--- /dev/null
+++ b/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
@@ -0,0 +1,14 @@
+diff --git a/src/external/pac_responder.m4 b/src/external/pac_responder.m4
+index 9072718..3501b6b 100644
+--- a/src/external/pac_responder.m4
++++ b/src/external/pac_responder.m4
+@@ -23,7 +23,8 @@ then
+         Kerberos\ 5\ release\ 1.18* | \
+         Kerberos\ 5\ release\ 1.19* | \
+         Kerberos\ 5\ release\ 1.20* | \
+-        Kerberos\ 5\ release\ 1.21*)
++        Kerberos\ 5\ release\ 1.21* | \
++        Kerberos\ 5\ release\ 1.22*)
+             krb5_version_ok=yes
+             AC_MSG_RESULT([yes])
+             ;;
