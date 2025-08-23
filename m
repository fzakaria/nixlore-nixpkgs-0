From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniproxy: fix build gettext 0.25
Date: Sat, 23 Aug 2025 10:22:00 +0000
Message-ID: <436152.patch.ff8a14998e18@nixpkgs.nixlore.dev>
In-Reply-To: <436152@nixpkgs.nixlore.dev>
References: <436152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436152/commits/ff8a14998e1852f8112a8cd97f4d93f82fcc0b55
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniproxy/gettext-0.25.patch | 14 ++++++++++++++
 pkgs/by-name/sn/sniproxy/package.nix        |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/sn/sniproxy/gettext-0.25.patch

diff --git a/pkgs/by-name/sn/sniproxy/gettext-0.25.patch b/pkgs/by-name/sn/sniproxy/gettext-0.25.patch
new file mode 100644
index 000000000000..9ca8353ad854
--- /dev/null
+++ b/pkgs/by-name/sn/sniproxy/gettext-0.25.patch
@@ -0,0 +1,14 @@
+diff --git a/configure.ac b/configure.ac
+index cac74f1..a6bc935 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -9,6 +9,9 @@ AM_INIT_AUTOMAKE([subdir-objects])
+ AM_SILENT_RULES([yes])
+ AC_GNU_SOURCE
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ # Checks for programs.
+ AC_PROG_CC_C99
+ # Required by automake < 1.14
diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 9714d6de36d1..9bc9fef31e34 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-htM9CrzaGnn1dnsWQ+0V6N65Og7rsFob3BlSc4UGfFU=";
   };
 
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
