From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.ImageScale: fix undefined libmvec symbols
Date: Tue, 13 Oct 2026 21:38:31 +0000
Message-ID: <573783.patch.8de2e3c3a31e@nixpkgs.nixlore.dev>
In-Reply-To: <573783@nixpkgs.nixlore.dev>
References: <573783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573783/commits/8de2e3c3a31ea447597457a43d1b5490ae240e35
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Image::Scale builds with -ffast-math, so GCC emits libmvec calls like
_ZGVbN2v_cos, but Scale.so was linked without -lm. DynaLoader then could
not resolve the symbols and every test failed at load time.

Linking -lm makes glibc's libm linker script pull in libmvec via
AS_NEEDED.

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d24dd6bf571..adcc3d0b9898 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17474,6 +17474,9 @@ with self;
       TestNoWarnings
     ];
     propagatedBuildInputs = [ pkgs.zlib ];
+    # -ffast-math makes GCC emit libmvec calls (e.g. _ZGVbN2v_cos), so link libm
+    # explicitly to pull in libmvec through glibc's AS_NEEDED linker script.
+    NIX_LDFLAGS = "-lm";
     makeMakerFlags = [
       "--with-jpeg-includes=${pkgs.libjpeg.dev}/include"
       "--with-jpeg-libs=${pkgs.libjpeg.out}/lib"
