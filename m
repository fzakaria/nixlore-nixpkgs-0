From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jimtcl: fix pkg-config detection when cross-compiling
Date: Sun, 11 Oct 2026 00:10:31 +0000
Message-ID: <572641.patch.3e21293cd463@nixpkgs.nixlore.dev>
In-Reply-To: <572641@nixpkgs.nixlore.dev>
References: <572641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572641/commits/3e21293cd463289a54d364af7c1f843ca2254881
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty sysroot != a valid sysroot. We allow the build to fall back to
pkg-config search paths in that case, which fixes armv7l-linux
cross-compilation.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ji/jimtcl/package.nix                    |  5 +++++
 .../ji/jimtcl/preserve-empty-sysroot-pkg-config.patch | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ji/jimtcl/preserve-empty-sysroot-pkg-config.patch

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index e551e07e3308..319744323dd8 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-MvsC82PMmh7PP1sXNwZRNDNFU7r5LWRA6YqvuvZ9yZE=";
   };
 
+  # An empty compiler sysroot must preserve Nix's pkg-config search paths.
+  patches = [
+    ./preserve-empty-sysroot-pkg-config.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     asciidoc
diff --git a/pkgs/by-name/ji/jimtcl/preserve-empty-sysroot-pkg-config.patch b/pkgs/by-name/ji/jimtcl/preserve-empty-sysroot-pkg-config.patch
new file mode 100644
index 000000000000..d27aad12967d
--- /dev/null
+++ b/pkgs/by-name/ji/jimtcl/preserve-empty-sysroot-pkg-config.patch
@@ -0,0 +1,11 @@
+--- a/autosetup/pkg-config.tcl
++++ b/autosetup/pkg-config.tcl
+@@ -68,7 +68,7 @@
+ 				set found 0
+ 			}
+ 		}
+-		if {[is-defined SYSROOT]} {
++		if {[get-define SYSROOT ""] ne ""} {
+ 			set sysroot [get-define SYSROOT]
+ 
+ 			# XXX: It's possible that these should be set only when invoking pkg-config
