From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breezy: avoid runtime dependency on build-time python packages
Date: Wed, 30 Sep 2026 13:08:26 +0000
Message-ID: <568659.patch.c3c0a36e6272@nixpkgs.nixlore.dev>
In-Reply-To: <568659@nixpkgs.nixlore.dev>
References: <568659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568659/commits/c3c0a36e6272b94e46a63ddb9d79fd15cf726b24
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Embedding the build-time PYTHONPATH into the output binary adds
unnecessary references to build-time tools, especially gcc-wrapper.

This is especially painful for setuptools-rust, which pulls in the
entire gcc-wrapper transitively.

Instead, breezy should embed the runtime `dependencies` attributes,
using the established buildPythonPath pattern.

Output closure size: 690.77 MiB -> 328.48 MiB
---
 pkgs/development/python-modules/breezy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/breezy/default.nix b/pkgs/development/python-modules/breezy/default.nix
index a02f3d322980..396766f72055 100644
--- a/pkgs/development/python-modules/breezy/default.nix
+++ b/pkgs/development/python-modules/breezy/default.nix
@@ -94,7 +94,8 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/brz --prefix PYTHONPATH : "$PYTHONPATH"
+    buildPythonPath "$out ${toString dependencies}"
+    wrapProgram $out/bin/brz --prefix PYTHONPATH : "$program_PYTHONPATH"
 
     # symlink for bazaar compatibility
     ln -s "$out/bin/brz" "$out/bin/bzr"
