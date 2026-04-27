From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] stdenv.mkDerivation: check that build inputs are empty individually
Date: Mon, 27 Apr 2026 04:06:53 +0000
Message-ID: <513858.patch.0d2799e68b58@nixpkgs.nixlore.dev>
In-Reply-To: <513858@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858/commits/0d2799e68b582e6655857b0394f147cc8849f88b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows short-circuiting and less concatenation. Thanks to the last
commit, this is now only meaningful if `hostPlatform != buildPlatform`.
---
 pkgs/stdenv/generic/make-derivation.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 101d25e5bfaf..74e819e0ec07 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -528,20 +528,19 @@ let
               # just used for their side-affects. Those might as well since the
               # hash can't be the same. See #32986.
               hostSuffix = optionalString (
-                hostSuffixNecessary &&
-                (
+                hostSuffixNecessary
+                && (
                   !(attrs ? outputHash)
                   ||
-                  (
-                    depsBuildTarget
-                    ++ depsBuildTargetPropagated
-                    ++ depsHostHost
-                    ++ depsHostHostPropagated
-                    ++ buildInputs
-                    ++ propagatedBuildInputs
-                    ++ depsTargetTarget
-                    ++ depsTargetTargetPropagated
-                  ) == [ ]
+                    depsBuildTarget == [ ]
+                    && depsBuildTargetPropagated == [ ]
+                    && depsHostHost == [ ]
+                    && depsHostHostPropagated == [ ]
+                    && buildInputs == [ ]
+                    && propagatedBuildInputs == [ ]
+                    && depsTargetTarget == [ ]
+                    && depsTargetTargetPropagated == [ ]
+
                 )
               ) stdenvHostSuffix;
 
