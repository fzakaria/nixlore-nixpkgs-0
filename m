From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librdata: init at 0-unstable-2023-10-03
Date: Wed, 06 Aug 2025 17:29:12 +0000
Message-ID: <431507.patch.8c32828aafbd@nixpkgs.nixlore.dev>
In-Reply-To: <431507@nixpkgs.nixlore.dev>
References: <431507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431507/commits/8c32828aafbdb0068cad5c8830b2f1e3d936539a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librdata/gettext-fix.patch | 12 ++++++++
 pkgs/by-name/li/librdata/package.nix       | 32 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/librdata/gettext-fix.patch
 create mode 100644 pkgs/by-name/li/librdata/package.nix

diff --git a/pkgs/by-name/li/librdata/gettext-fix.patch b/pkgs/by-name/li/librdata/gettext-fix.patch
new file mode 100644
index 000000000000..9f048d9b7e83
--- /dev/null
+++ b/pkgs/by-name/li/librdata/gettext-fix.patch
@@ -0,0 +1,12 @@
+diff --git a/configure.ac b/configure.ac
+index 19bd5be..d12a927 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -14,7 +14,6 @@ AC_ARG_ENABLE([sanitizers], AS_HELP_STRING([--enable-sanitizers], [Enable addres
+     [SANITIZERS="-fsanitize=address,bool,float-cast-overflow,integer-divide-by-zero,return,returns-nonnull-attribute,shift-exponent,signed-integer-overflow,unreachable,vla-bound -fsanitize-coverage=trace-pc-guard,indirect-calls,trace-cmp"], [SANITIZERS=""])
+ AC_SUBST([SANITIZERS])
+ 
+-AM_ICONV
+ 
+ AC_CANONICAL_HOST
+ AS_CASE([$host],
diff --git a/pkgs/by-name/li/librdata/package.nix b/pkgs/by-name/li/librdata/package.nix
new file mode 100644
index 000000000000..fc077f2fb698
--- /dev/null
+++ b/pkgs/by-name/li/librdata/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "librdata";
+  version = "0-unstable-2023-10-03";
+
+  src = fetchFromGitHub {
+    owner = "WizardMac";
+    repo = "librdata";
+    rev = "33bd276ecb0bbcd8997ccc71a544149b3da0d940";
+    hash = "sha256-njTlKK++v7IbaRWJw8hWpE4tXh8MjPRijacqor7Rwes=";
+  };
+
+  patches = [ ./gettext-fix.patch ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = {
+    description = "Read and write R data frames from C";
+    homepage = "https://github.com/WizardMac/librdata";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.all;
+  };
+}
