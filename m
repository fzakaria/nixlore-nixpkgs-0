From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] stfl: use the target's ar and ranlib whenever cross-compiling
Date: Fri, 09 Oct 2026 04:39:21 +0000
Message-ID: <571984.patch.93aa7c0db524@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984/commits/93aa7c0db5247e5a2a677ab246718958ac972324
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were only substituted when building statically, so cross builds of
the shared library still ran the build platform's archiver.
---
 pkgs/by-name/st/stfl/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stfl/package.nix b/pkgs/by-name/st/stfl/package.nix
index 7334b5ba4d7d..2b3a56c760ac 100644
--- a/pkgs/by-name/st/stfl/package.nix
+++ b/pkgs/by-name/st/stfl/package.nix
@@ -40,12 +40,14 @@ stdenv.mkDerivation {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i s/-soname/-install_name/ Makefile
   ''
-  # upstream builds shared library unconditionally. Also, it has no
-  # support for cross-compilation.
-  + lib.optionalString stdenv.hostPlatform.isStatic ''
-    sed -i 's/all:.*/all: libstfl.a stfl.pc/' Makefile
+  # upstream has no support for cross-compilation.
+  + lib.optionalString (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) ''
     sed -i 's/\tar /\t${stdenv.cc.targetPrefix}ar /' Makefile
     sed -i 's/\tranlib /\t${stdenv.cc.targetPrefix}ranlib /' Makefile
+  ''
+  # upstream builds shared library unconditionally.
+  + lib.optionalString stdenv.hostPlatform.isStatic ''
+    sed -i 's/all:.*/all: libstfl.a stfl.pc/' Makefile
     sed -i '/install -m 644 libstfl.so./d' Makefile
     sed -i '/ln -fs libstfl.so./d' Makefile
   '';
