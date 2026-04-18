From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] darwin.libresolv: fix build with updated source release headers
Date: Sat, 18 Apr 2026 19:01:53 +0000
Message-ID: <511211.patch.2cf34d4d1b58@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/2cf34d4d1b58a3dccffc41f824d0db7c5b2969a6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/li/libresolv/meson.build.in            | 1 +
 pkgs/os-specific/darwin/by-name/li/libresolv/package.nix  | 8 +-------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in b/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
index 0c1adce503a5..1a940f314558 100644
--- a/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/li/libresolv/meson.build.in
@@ -7,6 +7,7 @@ add_project_arguments(
     '-DCOMMON_DIGEST_FOR_RFC_1321', # To enable legacy `MD5` APIs in CommonCrypto.
     # This is not defined automatically by Clang. Not having them defined causes compilation failures.
     '-DTARGET_OS_BRIDGE=0',
+    '-DTARGET_OS_EXCLAVEKIT=0',
     language : 'c',
 )
 
diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
index 1ff3f3b70474..484c2c966580 100644
--- a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
@@ -8,13 +8,7 @@
 
 let
   configd = sourceRelease "configd";
-  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
-  dyld = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = "dyld";
-    rev = "dyld-1160.6";
-    hash = "sha256-6P/Da6xP19vmaCROoYv9pl7DaW3/U+qZBJT8PD33bn0=";
-  };
+  dyld = sourceRelease "dyld";
   Libinfo = sourceRelease "Libinfo";
   Libnotify = sourceRelease "Libnotify";
 
