From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] mkPackage: Expose fixpoint root as .internals
Date: Sat, 11 Apr 2026 15:41:57 +0000
Message-ID: <509008.patch.d10e2521ee84@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/d10e2521ee84ebef64c59eb09ed865025479d99e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving no access at all would be really annoying for debugging.

Unlike `mkDerivation`, which makes no distinction between intentional
and internal package attributes, this gives a signal that when you're
using it, you are more likely to have to change your code at some point.
(besides keeping the public package attrs _relevant_)
---
 pkgs/build-support/package/make-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 647389bea80a..81052f767578 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -85,6 +85,8 @@ let
             }
           );
 
+        internals = this;
+
         # TODO: Support legacy attrs like passthru?
         overrideAttrs =
           f:
