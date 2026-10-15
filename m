From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.git.lix: 2.96.0-pre-20260408_bc9fb560ac2d -> 2.97.0-pre-20261014_3c5f629014e9
Date: Thu, 15 Oct 2026 22:31:03 +0000
Message-ID: <574633.patch.f47f74face14@nixpkgs.nixlore.dev>
In-Reply-To: <574633@nixpkgs.nixlore.dev>
References: <574633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574633/commits/f47f74face14f37bb36e16524517f8416b7e4860
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current main has the mimalloc Meson option. The mTLS plugin includes
the generated zngur header, so that target is ordered first.

Assisted-by: Grok Build (Grok 4.7)
---
 pkgs/tools/package-management/lix/default.nix         |  7 ++++++-
 pkgs/tools/package-management/lix/git.nix             | 11 +++++++----
 .../lix/lix-plugin-zngur-header.patch                 | 11 +++++++++++
 3 files changed, 24 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/tools/package-management/lix/lix-plugin-zngur-header.patch

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 39c86f7687e2..409979ea4ca6 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -201,7 +201,12 @@ lib.makeExtensible (
     git = self.makeLixScope {
       attrName = "git";
 
-      lix-args = import ./git.nix { inherit fetchFromGitea rustPlatform; };
+      lix-args = (import ./git.nix { inherit fetchFromGitea rustPlatform; }) // {
+        patches = [
+          ./lix-rs-tests-whole-archive.patch
+          ./lix-plugin-zngur-header.patch
+        ];
+      };
     };
 
     latest = self.lix_2_95;
diff --git a/pkgs/tools/package-management/lix/git.nix b/pkgs/tools/package-management/lix/git.nix
index 541a2bbac196..944326ee5460 100644
--- a/pkgs/tools/package-management/lix/git.nix
+++ b/pkgs/tools/package-management/lix/git.nix
@@ -3,19 +3,22 @@
   rustPlatform,
 }:
 rec {
-  version = "2.96.0-pre-20260408_${builtins.substring 0 12 src.rev}";
+  version = "2.97.0-pre-20261014_${builtins.substring 0 12 src.rev}";
+
+  useMimalloc = true;
+  useLicxxbridge = true;
 
   src = fetchFromGitea {
     domain = "git.lix.systems";
     owner = "lix-project";
     repo = "lix";
-    rev = "bc9fb560ac2d36cd317a856ee96785ea2055fbff";
-    hash = "sha256-bONRPjhk5OZdnkQZexZNJzlvwIPg31Gy7fNiwGoX3BQ=";
+    rev = "3c5f629014e92037f9e446863441bcc5ba94eae3";
+    hash = "sha256-q1afbP0uTTIFPUC4KMHbta+61saOMKQTsRbdvOs7rTw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     name = "lix-${version}";
     inherit src;
-    hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
+    hash = "sha256-aLLl8Zp9txhAxlBj55lOo25NSz0z33pg1XDdEdCppy8=";
   };
 }
diff --git a/pkgs/tools/package-management/lix/lix-plugin-zngur-header.patch b/pkgs/tools/package-management/lix/lix-plugin-zngur-header.patch
new file mode 100644
index 000000000000..9bd39d3aae1a
--- /dev/null
+++ b/pkgs/tools/package-management/lix/lix-plugin-zngur-header.patch
@@ -0,0 +1,11 @@
+diff --git a/contrib/plugins/meson.build b/contrib/plugins/meson.build
+--- a/contrib/plugins/meson.build
++++ b/contrib/plugins/meson.build
+@@ -1,6 +1,7 @@
+ plugin_mtls_store = shared_module(
+   'plugin_mtls_store',
+   'plugin_mtls_store.cc',
++  lixrs_zngur_bridge[1],
+   # don't link liblix* into plugins (host process provides them at runtime).
+   # Explicitly link curl so it binds to Nix-store libcurl, not /usr/lib/libcurl.
+   dependencies : [
