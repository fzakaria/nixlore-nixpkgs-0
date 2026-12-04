From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_12/12]_windows.mingw=5Fw64:_don=E2=80=99t_strip_on_ARM64?= =?utf-8?q?EC?=
Date: Fri, 04 Dec 2026 15:37:20 +0000
Message-ID: <597544.patch.54e6d28e8b86@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/54e6d28e8b86c8ba30a4326b7722e8f972fb6c6a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, this causes LLD to crash when trying to link.
---
 pkgs/os-specific/windows/mingw-w64/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index e369876bd1d3..8a30ed54cc69 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation {
     (lib.enableFeature stdenv.hostPlatform.isAarch64 "libarm64")
   ];
 
+  # For some reason, stripping the archives breaks MinGW for ARM64EC, causing LLD to crash when linking them.
+  dontStrip = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isEC;
+
   # MinGW has no pthreads of its own; threading goes through the Win32 API
   # declared by these headers. See `threadModel` in
   # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix.
