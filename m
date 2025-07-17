From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caribou: fix build with gettext 0.25
Date: Thu, 17 Jul 2025 07:58:52 +0000
Message-ID: <426025.patch.5c0641265503@nixpkgs.nixlore.dev>
In-Reply-To: <426025@nixpkgs.nixlore.dev>
References: <426025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426025/commits/5c06412655034b7dcc4f1362b438c614dac5a8ce
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caribou/gettext-0.25.patch | 12 ++++++++++++
 pkgs/by-name/ca/caribou/package.nix        |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ca/caribou/gettext-0.25.patch

diff --git a/pkgs/by-name/ca/caribou/gettext-0.25.patch b/pkgs/by-name/ca/caribou/gettext-0.25.patch
new file mode 100644
index 000000000000..6c36e45f6b01
--- /dev/null
+++ b/pkgs/by-name/ca/caribou/gettext-0.25.patch
@@ -0,0 +1,12 @@
+diff --git a/configure.ac b/configure.ac
+index 52dea73..6b1a818 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -5,6 +5,8 @@ AC_INIT([caribou],
+         [caribou])
+
+ AC_CONFIG_MACRO_DIR([m4])
++AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.25])
+
+ AM_PROG_LIBTOOL
diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
index 6f1092e0da7d..be87c6bf92fd 100644
--- a/pkgs/by-name/ca/caribou/package.nix
+++ b/pkgs/by-name/ca/caribou/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/d41c8e44b12222a290eaca16703406b113a630c6.patch";
       hash = "sha256-yIsEqSflpAdQPAB6eNr6fctxzyACu7N1HVfMIdCQou0=";
     })
+    # Fix build with gettext 0.25
+    ./gettext-0.25.patch
   ];
 
   nativeBuildInputs = [
