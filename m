From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stag: fix `gcc-15` build (drom `-Werror`)
Date: Thu, 15 Jan 2026 22:31:55 +0000
Message-ID: <480495.patch.792a60c3f134@nixpkgs.nixlore.dev>
In-Reply-To: <480495@nixpkgs.nixlore.dev>
References: <480495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480495/commits/792a60c3f134e841d3823194637763c425155384
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `stag` build fails on `master` as:

    $ nix build --no-link -f. -L stag
    stag> view.c:55:26: error: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (10 chars into 9 available) [-Werror=unterminated-string-initialization]
    stag>    55 |   char unitprefixes[9] = " KMGTPEZY";
    stag>       |                          ^~~~~~~~~~~
    stag> cc1: all warnings being treated as errors
    stag> make: *** [Makefile:12: stag] Error 1

Blanket `-Werror` is usually prone to failure on new
compiler versions. Let's drom `-Werror`.
---
 pkgs/applications/misc/stag/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/stag/default.nix b/pkgs/applications/misc/stag/default.nix
index 3443179133b0..f5507ba47824 100644
--- a/pkgs/applications/misc/stag/default.nix
+++ b/pkgs/applications/misc/stag/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail \
+      ' -Werror ' ' '
+  '';
+
   buildInputs = [ curses ];
 
   installPhase = ''
