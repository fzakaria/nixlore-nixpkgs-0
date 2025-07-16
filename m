From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scanmem: fix build with gettext 0.25
Date: Wed, 16 Jul 2025 07:49:40 +0000
Message-ID: <425712.patch.4e1c00747a1f@nixpkgs.nixlore.dev>
In-Reply-To: <425712@nixpkgs.nixlore.dev>
References: <425712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425712/commits/4e1c00747a1f35f6a9f6cb25f35f01d931f3f69a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanmem/gettext-0.25.patch | 14 ++++++++++++++
 pkgs/by-name/sc/scanmem/package.nix        |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/sc/scanmem/gettext-0.25.patch

diff --git a/pkgs/by-name/sc/scanmem/gettext-0.25.patch b/pkgs/by-name/sc/scanmem/gettext-0.25.patch
new file mode 100644
index 000000000000..4c55c4ba2c0f
--- /dev/null
+++ b/pkgs/by-name/sc/scanmem/gettext-0.25.patch
@@ -0,0 +1,14 @@
+diff --git a/configure.ac b/configure.ac
+index f6ee0b9..378a3c9 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -111,6 +111,9 @@ AS_IF([test "x$with_readline" != "xno"], [
+   ])
+ ])
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ GETTEXT_PACKAGE=GameConqueror
+ AC_SUBST(GETTEXT_PACKAGE)
+ AC_DEFINE_UNQUOTED([GETTEXT_PACKAGE], ["$GETTEXT_PACKAGE"],
diff --git a/pkgs/by-name/sc/scanmem/package.nix b/pkgs/by-name/sc/scanmem/package.nix
index 42f665e2093a..21dd7593c252 100644
--- a/pkgs/by-name/sc/scanmem/package.nix
+++ b/pkgs/by-name/sc/scanmem/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     sha256 = "17p8sh0rj8yqz36ria5bp48c8523zzw3y9g8sbm2jwq7sc27i7s9";
   };
 
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gobject-introspection
