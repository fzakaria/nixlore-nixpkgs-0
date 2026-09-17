From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] octave: Explain why --with-x=no id added for Darwin
Date: Thu, 17 Sep 2026 12:05:47 +0000
Message-ID: <564194.patch.541264e6b4ac@nixpkgs.nixlore.dev>
In-Reply-To: <564194@nixpkgs.nixlore.dev>
References: <564194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564194/commits/541264e6b4ac3dca39284fea267d92c49ed694ff
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 4a1ceb403973..d23f0e0c43e6 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -199,6 +199,22 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature enableReadline "readline")
     (lib.withFeatureAs enableQt "qt" (lib.versions.major qt6Packages.qtbase.version))
   ]
+  # Ideally octave would have realized by itself that x is irrelevant for
+  # darwin, but from some reason without this flag the build fails with a
+  # compilation error:
+  #
+  #    In file included from libinterp/dldfcn/__init_fltk__.cc:74:
+  #    In file included from /nix/store/3r8msa1x0x08rgf075vig01w1i2lkbhm-fltk-1.3.11/include/FL/fl_draw.H:27:
+  #    In file included from /nix/store/3r8msa1x0x08rgf075vig01w1i2lkbhm-fltk-1.3.11/include/FL/x.H:30:
+  #    /nix/store/3r8msa1x0x08rgf075vig01w1i2lkbhm-fltk-1.3.11/include/FL/mac.H:32:25: error: typedef redefinition with different types ('class FLWindow *' vs 'XID' (aka 'unsigned long'))
+  #       32 | typedef class FLWindow *Window; // pointer to the FLWindow objective-c class
+  #          |                         ^
+  #    /nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include/X11/X.h:96:13: note: previous definition is here
+  #       96 | typedef XID Window;
+  #          |             ^
+  #      CXX      libinterp/dldfcn/__init_gnuplot___la-__init_gnuplot__.lo
+  #    1 error generated.
+  #
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--with-x=no" ];
 
   # Keep a copy of the octave tests detailed results in the output
