From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2: make sure MAC_OS_X_VERSION_MAX_ALLOWED is set
Date: Wed, 25 Nov 2026 17:39:50 +0000
Message-ID: <593177.patch.82f07eeb8912@nixpkgs.nixlore.dev>
In-Reply-To: <593177@nixpkgs.nixlore.dev>
References: <593177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593177/commits/82f07eeb89120a31fb8aebc69f16fcfe53fb7e6b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without setting this, some of the macro-based availability checks in
Python 2 will fall back to very old versions of things. This wasn’t a
problem until Clang 22, which started flagging incompatible pointer type
conversions as errors by default.

In particular, `Modules/getpath.c` tries to pass a `long*` instead of a
`uint32_t*` to `_NSExecutablePath`, which is a pointer to a 64-bit value
on modern (i.e., 64-bit, ARM64) Darwin.
---
 pkgs/development/misc/resholve/cpython-2.7/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/misc/resholve/cpython-2.7/default.nix b/pkgs/development/misc/resholve/cpython-2.7/default.nix
index e68c988ca0b4..f65ae942cc5a 100644
--- a/pkgs/development/misc/resholve/cpython-2.7/default.nix
+++ b/pkgs/development/misc/resholve/cpython-2.7/default.nix
@@ -212,6 +212,10 @@ let
     substituteInPlace configure --replace '`/usr/bin/arch`' '"i386"'
     substituteInPlace Lib/multiprocessing/__init__.py \
       --replace 'os.popen(comm)' 'os.popen("${coreutils}/bin/nproc")'
+
+    # Explicitly set the max version allowed to the SDK version. Otherwise, some
+    # macro-based availability checks will fall back to very old versions.
+    export CFLAGS+=" -DMAC_OS_X_VERSION_MAX_ALLOWED=$NIX_APPLE_SDK_VERSION"
   '';
 
   configureFlags =
