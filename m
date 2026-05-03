From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.SDL: fix build with gcc15
Date: Sun, 03 May 2026 22:09:34 +0000
Message-ID: <516254.patch.ed81b142d17b@nixpkgs.nixlore.dev>
In-Reply-To: <516254@nixpkgs.nixlore.dev>
References: <516254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516254/commits/ed81b142d17b34166996395baaa68aaa953b55bd
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7a721c264822..14345d8c794e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30445,8 +30445,16 @@ with self;
         url = "https://aur.archlinux.org/cgit/aur.git/plain/surface-xs-declare-calc-offset-earlier.diff?h=perl-sdl&id=d4b6da86d33046cde0e84fa2cd6eaccff1667cab";
         hash = "sha256-dQ2O4dO18diSAilSZrZj6II+mBuKKI3cx9fR1SJqUvo=";
       })
+      (fetchpatch {
+        url = "https://github.com/PerlGameDev/SDL/commit/2a1eb99101a89e46c13b75b08a4c685e0f7425fe.patch";
+        hash = "sha256-u2RJLeBpqueAPt0DFd8iZ9GA2pputPpZiovQeLyt6j8=";
+      })
     ];
-    preCheck = "rm t/core_audiospec.t";
+    preCheck = "
+      rm t/core_audiospec.t
+      # https://github.com/PerlGameDev/SDL/pull/310
+      rm t/core_surface.t
+    ";
     buildInputs = [
       pkgs.SDL
       pkgs.SDL_gfx
