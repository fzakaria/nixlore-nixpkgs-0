From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: restore postFixup dropped in 1.65.0 bump
Date: Tue, 28 Apr 2026 15:39:22 +0000
Message-ID: <514443.patch.9830d0171493@nixpkgs.nixlore.dev>
In-Reply-To: <514443@nixpkgs.nixlore.dev>
References: <514443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514443/commits/9830d0171493ca91693ee6adba812d8fb43dde7e
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 6ff493e7a8c3 ("aws-lc: 1.56.0 -> 1.65.0") silently removed
postFixup along with the version bump (no mention in the message).
The hook clears a broken INTERFACE_INCLUDE_DIRECTORIES baked into
AWS-LC's *-targets.cmake files, where _IMPORT_PREFIX is hardcoded to
\$out (which has no headers under multi-output splitting) instead of
\$dev. Without the fix, downstream CMake consumers using
find_dependency(LibCrypto) fail to locate aws-lc headers.

The pattern is updated to match AWS-LC's current cmake output format,
which prepends a generator expression that wasn't present in older
versions — likely why the bump's --replace-fail was silently failing.
Both crypto-targets.cmake and ssl-targets.cmake are covered.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/aw/aws-lc/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 82c9506c9ca5..86f5e7d7b1d1 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -54,6 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  # AWS-LC's generated *-targets.cmake files hardcode _IMPORT_PREFIX to $out
+  # and set INTERFACE_INCLUDE_DIRECTORIES to "$out/include", but headers live
+  # in $dev/include under multi-output splitting. Clear the broken claim so
+  # consumers fall back to stdenv's normal include-path propagation via
+  # buildInputs (which correctly resolves to $dev/include).
+  postFixup = ''
+    for f in $out/lib/{crypto,ssl}/cmake/*/*-targets.cmake; do
+      substituteInPlace "$f" \
+        --replace-fail \
+          'INTERFACE_INCLUDE_DIRECTORIES "\$<\$<BOOL:1>:>;''${_IMPORT_PREFIX}/include"' \
+          'INTERFACE_INCLUDE_DIRECTORIES ""'
+    done
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   passthru = {
