From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.BoostGeometryUtils: fix build with GCC 16
Date: Thu, 26 Nov 2026 20:46:15 +0000
Message-ID: <593831.patch.e5a1036dfa98@nixpkgs.nixlore.dev>
In-Reply-To: <593831@nixpkgs.nixlore.dev>
References: <593831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593831/commits/e5a1036dfa980065cfbbdbc14ac14f38ca538bc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
(cherry picked from commit 8daaf8442608ace4ff53327f1c143ebcea55335b)
---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 665328c52b4b..13d24bb0935f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2700,13 +2700,13 @@ with self;
       # Fix out of memory error on Perl 5.19.4 and later.
       ../development/perl-modules/boost-geometry-utils-fix-oom.patch
     ];
-    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Clang on Darwin defaults to a newer C++ mode where the old bundled Boost
-      # headers no longer compile.
+    postPatch = ''
+      # The old bundled Boost headers do not compile in newer default C++ modes.
       substituteInPlace Build.PL \
         --replace-fail "extra_compiler_flags => [qw(-DHAS_BOOL)]" \
           "extra_compiler_flags => [qw(-DHAS_BOOL -std=c++14)]"
-
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Avoid Boost.MPL enum wrappers that modern Clang rejects as out-of-range
       # enum constant expressions.
       substituteInPlace src/boost/numeric/conversion/detail/int_float_mixture.hpp \
