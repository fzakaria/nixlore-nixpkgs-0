From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-required-mounts: Gracefully exit when derivation is absent
Date: Wed, 02 Sep 2026 11:10:24 +0000
Message-ID: <559103.patch.8fcef189ded0@nixpkgs.nixlore.dev>
In-Reply-To: <559103@nixpkgs.nixlore.dev>
References: <559103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559103/commits/8fcef189ded0162751757764bdf405d5af24bf74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When derivation is absent, current code would prevent the build and
produce an unexpected error like this:

  ERROR:root:/nix/store/qs3g6m1yyms1l9qhqwkvwh5jb7a6n9as-pre-eval.drv doesn't exist. Cf. https://github.com/NixOS/nix/issues/9272 Exiting the hook
  ERROR:root:Couldn't parse the output of`nix show-derivation`. Expected JSON, observed:
  ERROR:root:
  Traceback (most recent call last):
    File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/bin/.nix-required-mounts-wrapped", line 9, in <module>
      sys.exit(entrypoint())
               ~~~~~~~~~~^^
    File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/lib/python3.13/site-packages/nix_required_mounts.py", line 294, in entrypoint
      parsed_drv: dict = parse_derivation(args.derivation_path, args.nix_exe)
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/lib/python3.13/site-packages/nix_required_mounts.py", line 91, in parse_derivation
      [canon_drv_path] = parsed_drv.keys()
                         ^^^^^^^^^^
  UnboundLocalError: cannot access local variable 'parsed_drv' where it is not associated with a value

Fix this by actually exiting as the log suggests instead of letting
Python eat its tail.

This lets us use builders with nix-required-mounts for regular remote
builds without pushing derivations to them.

(cherry picked from commit de49de0a75f67628ad0edfc18c77c2600be4931e)
---
 .../ni/nix-required-mounts/nix_required_mounts.py     | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
index 10fa6b3f5c8d..ab57684a5b47 100644
--- a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
+++ b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
@@ -55,7 +55,7 @@ parser.add_argument("-v", "--verbose", action="count", default=0)
 
 def parse_derivation(
     derivation_path: PathString, nix_exe: PathString | None
-) -> dict:
+) -> dict | None:
     """Extract the content of a .drv file into a JSON dict"""
     if not Path(derivation_path).exists():
         logging.error(
@@ -63,6 +63,7 @@ def parse_derivation(
             " Cf. https://github.com/NixOS/nix/issues/9272"
             " Exiting the hook",
         )
+        return None
 
     proc = subprocess.run(
         [
@@ -86,7 +87,8 @@ def parse_derivation(
             f". Expected JSON, observed: {output_str}",
         )
         logging.error(textwrap.indent(output_str, prefix=" " * 4))
-        logging.info("Exiting the nix-required-binds hook")
+        logging.info("Exiting the nix-required-mounts hook")
+        return None
 
     [canon_drv_path] = parsed_drv.keys()
 
@@ -291,7 +293,10 @@ def entrypoint() -> None:
     with open(args.patterns, "r") as f:
         patterns = json.load(f)
 
-    parsed_drv: dict = parse_derivation(args.derivation_path, args.nix_exe)
+    parsed_drv: dict | None = parse_derivation(args.derivation_path, args.nix_exe)
+    if parsed_drv is None:
+        # Details are already logged in parse_derivation
+        return
     features: set[str] = get_required_system_features(parsed_drv)
     required_patterns: AllowedPatterns = patterns_for_features(
         patterns, features
