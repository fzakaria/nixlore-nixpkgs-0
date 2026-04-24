From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPython*: enabled __structuredAttrs support by default
Date: Fri, 24 Apr 2026 22:18:26 +0000
Message-ID: <513200.patch.fa102cc6deeb@nixpkgs.nixlore.dev>
In-Reply-To: <513200@nixpkgs.nixlore.dev>
References: <513200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513200/commits/fa102cc6deeb8174e3e57d3ec0084669c831ff40
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably not going to work but I'm curious how far we are to
this working.

Link: https://github.com/NixOS/nixpkgs/issues/205690
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/interpreters/python/mk-python-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 042fd47e8661..8cfc26533227 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -146,6 +146,9 @@ lib.extendMkDerivation {
       # Enabled to detect some (native)BuildInputs mistakes
       strictDeps ? true,
 
+      # Enabled __structuredAttrs https://github.com/NixOS/nixpkgs/issues/205690
+      __structuredAttrs ? true,
+
       outputs ? [ "out" ],
 
       # used to disable derivation, useful for specific python versions
@@ -381,7 +384,7 @@ lib.extendMkDerivation {
         ]
       );
 
-      inherit strictDeps;
+      inherit strictDeps __structuredAttrs;
 
       env = {
         LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
