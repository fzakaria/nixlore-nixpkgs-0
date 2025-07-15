From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galculator: fix build with gettext 0.25
Date: Tue, 15 Jul 2025 21:53:15 +0000
Message-ID: <425588.patch.52ed025bb44c@nixpkgs.nixlore.dev>
In-Reply-To: <425588@nixpkgs.nixlore.dev>
References: <425588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425588/commits/52ed025bb44cd1d47cff6a43f49a99a8f3814695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galculator/gettext-0.25.patch | 14 ++++++++++++++
 pkgs/by-name/ga/galculator/package.nix        |  1 +
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ga/galculator/gettext-0.25.patch

diff --git a/pkgs/by-name/ga/galculator/gettext-0.25.patch b/pkgs/by-name/ga/galculator/gettext-0.25.patch
new file mode 100644
index 000000000000..ed992f578e92
--- /dev/null
+++ b/pkgs/by-name/ga/galculator/gettext-0.25.patch
@@ -0,0 +1,14 @@
+diff --git a/configure.in b/configure.in
+index d71fc6a..fd14845 100644
+--- a/configure.in
++++ b/configure.in
+@@ -7,6 +7,9 @@ AM_MAINTAINER_MODE
+ AC_CONFIG_MACRO_DIR([m4])
+ AC_CONFIG_HEADER(config.h)
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ AC_PROG_CC
+ AC_PROG_INTLTOOL(, no-xml)
+ AC_ISC_POSIX
diff --git a/pkgs/by-name/ga/galculator/package.nix b/pkgs/by-name/ga/galculator/package.nix
index 08458baca22d..56944fc0e439 100644
--- a/pkgs/by-name/ga/galculator/package.nix
+++ b/pkgs/by-name/ga/galculator/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/galculator/galculator/commit/501a9e3feeb2e56889c0ff98ab6d0ab20348ccd6.patch";
       hash = "sha256-qVJHcfJTtl0hK8pzSp6MjhYAh1NbIIWr3rBDodIYBvk=";
     })
+    ./gettext-0.25.patch
   ];
 
   nativeBuildInputs = [
