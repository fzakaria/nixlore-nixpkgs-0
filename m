From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] minimal-bootstrap: enable i686-unknown-linux-musl
Date: Thu, 05 Feb 2026 19:40:06 +0000
Message-ID: <487398.patch.1a7671bdf1f7@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/1a7671bdf1f7454e0713f955c5fad9b950f9b43a
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrapping stdenv on i686-unknown-linux-musl was previously broken
due to an issue concerning the Frankenstein musl GCC and the Perl
configure script.

As a hack, the minimal-bootstrap gcc believes it is targeting glibc
on i686-unknown-linux-musl. This causes the stack protector runtime to
encounter linking issues when the Frankenstein GCC is used with
-fstack-protector or -fstack-protector-strong. This confuses the Perl
configure script and causes a compilation error in its LC_ALL probe.

This patch overrides the stack protector flag with GCC specs for the
initial bootstrap gcc, which works around this issue.
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index 1503102a4118..a5daaf5af3d7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -154,7 +154,9 @@ bash.runCommand "${pname}-${version}"
       --disable-libsanitizer \
       --disable-lto \
       --disable-multilib \
-      --disable-plugin
+      --disable-plugin \
+      --disable-libssp \
+      --with-specs="-fno-stack-protector"
 
     # Build
     make -j $NIX_BUILD_CORES
