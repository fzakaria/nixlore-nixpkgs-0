From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python: pass argv0 to python scripts via env NIX_PYTHONSCRIPT
Date: Thu, 11 Sep 2025 21:51:09 +0000
Message-ID: <442206.patch.a4f4e7c26884@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206/commits/a4f4e7c268843d6bcb4afea33bf898c0e4b270ed
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/wrap-python.nix | 5 ++++-
 pkgs/development/interpreters/python/wrap.sh         | 4 ++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..fe0567ed7f57 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -45,11 +45,14 @@ makePythonHook {
       # * Sets argv[0] to the original application's name; otherwise it would be .foo-wrapped.
       #   Python doesn't support `exec -a`.
       # * Adds all required libraries to sys.path via `site.addsitedir`. It also handles *.pth files.
+      # * Adds optional libraries to sys.path when calling from a python environment.
       preamble = ''
+        import os
         import sys
         import site
         import functools
-        sys.argv[0] = '"'$(readlink -f "$f")'"'
+        sys.argv[0] = os.environ.pop("NIX_PYTHONSCRIPT", sys.argv[0])
+        site.addsitedir(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), "..", "${python.sitePackages}"),site._init_pathinfo())
         functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
       '';
 
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..3082f9859044 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -92,6 +92,10 @@ wrapPythonProgramsIn() {
 
                     local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")
                     wrapProgram "${wrapProgramArgs[@]}"
+
+                    # Python doesn't support `exec -a`. We have to use environment
+                    # to pass argv[0]
+                    sed -i '2iexport NIX_PYTHONSCRIPT="$0"' "$f"
                 fi
             fi
         done
