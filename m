From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] buildPythonPackage: handle checkPhase -> installCheckPhase with a dynamic nulling attribute
Date: Tue, 20 Oct 2026 12:19:47 +0000
Message-ID: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/d11b0ac1c4c29e2d1fa9caa489ca5e7964b5239f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid unnecessary set merging.
---
 .../interpreters/python/mk-python-derivation.nix         | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index d91c498154a5..1d91bf884758 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -398,6 +398,10 @@ lib.extendMkDerivation {
       nativeInstallCheckInputs = nativeCheckInputs ++ attrs.nativeInstallCheckInputs or [ ];
       installCheckInputs = checkInputs ++ attrs.installCheckInputs or [ ];
 
+      # If given use the specified checkPhase, otherwise use the setup hook.
+      # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
+      ${if attrs ? checkPhase then "installCheckPhase" else null} = attrs.checkPhase;
+
       inherit dontWrapPythonPrograms;
 
       postFixup =
@@ -556,11 +560,6 @@ lib.extendMkDerivation {
           };
         };
       };
-    }
-    // optionalAttrs (attrs ? checkPhase) {
-      # If given use the specified checkPhase, otherwise use the setup hook.
-      # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
-      installCheckPhase = attrs.checkPhase;
     };
 
   # This derivation transformation function must be independent to `attrs`
