From: "Steven Lamphear" <steven@stevenlamphear.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxguitar: 1.6.6 -> 2.0.1
Date: Sun, 28 Dec 2025 06:30:39 +0000
Message-ID: <474730.patch.a57484a5dd98@nixpkgs.nixlore.dev>
In-Reply-To: <474730@nixpkgs.nixlore.dev>
References: <474730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474730/commits/a57484a5dd9830ea2705652400b55f10cfd10db0
X-GitHub-Login: slamphear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swt/disable-werror.patch | 6 ++++++
 pkgs/by-name/sw/swt/package.nix          | 4 ++++
 pkgs/by-name/tu/tuxguitar/package.nix    | 4 ++--
 3 files changed, 12 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sw/swt/disable-werror.patch

diff --git a/pkgs/by-name/sw/swt/disable-werror.patch b/pkgs/by-name/sw/swt/disable-werror.patch
new file mode 100644
index 000000000000..3b0e969af219
--- /dev/null
+++ b/pkgs/by-name/sw/swt/disable-werror.patch
@@ -0,0 +1,6 @@
+diff --git a/library/make_linux.mak b/library/make_linux.mak
+--- a/library/make_linux.mak
++++ b/library/make_linux.mak
+@@ -114,0 +115,1 @@
++CFLAGS += -Wno-error=deprecated-declarations
+
diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index da7139ae86b1..d1c0d07471fd 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -60,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
+  patches = [
+    ./disable-werror.patch
+  ];
+
   nativeBuildInputs = [
     jdk
     stripJavaArchivesHook
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index f5ea260fe73d..16ded0e0b9a6 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -16,12 +16,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.6";
+  version = "2.0.1";
   pname = "tuxguitar";
 
   src = fetchurl {
     url = "https://github.com/helge17/tuxguitar/releases/download/${finalAttrs.version}/tuxguitar-${finalAttrs.version}-linux-swt-amd64.tar.gz";
-    hash = "sha256-kfPk+IIg5Q4Fc9HMS0kxxCarlbJjVKluIvz8KpDjJLM=";
+    hash = "sha256-psWt/gzFc5JeFed/2xzNpMAagmYebAOOKSedABt/bqM=";
   };
 
   nativeBuildInputs = [
