From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] layers.stdenvMkDerivation: expose `outputs` list on public
Date: Sat, 11 Apr 2026 15:42:12 +0000
Message-ID: <509008.patch.6af561b4dbb4@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/6af561b4dbb43bf81385047bbdad0b7ebfa5c641
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match `stdenv.mkDerivation`'s public surface so consumers that iterate
`pkg.outputs` (or otherwise read the outputs list directly off the
package) see the same thing via the mkPackage path as via the legacy
path. The layer already exposes each individual output as a keyed
attrset (`pkg.dev`, `pkg.man`, ...) via `lib.genAttrs` on
`this.drvAttrs.outputs`; this just adds the list itself alongside
them.

A regression test asserting `pkg.outputs` parity between
`mkDerivationAsPackage` and `stdenv.mkDerivation` for a three-output
package is added in the next commit.
---
 pkgs/build-support/package/make-package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 6145f7fab1ae..7d1724709307 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -399,6 +399,10 @@ let
           drvPath =
             assert this.validity.handled;
             this.drvOutAttrs.drvPath;
+          # Match `stdenv.mkDerivation`'s public surface so consumers
+          # that iterate `pkg.outputs` see the same list in both
+          # forms.
+          inherit (this.drvAttrs) outputs;
         }
         // outputs;
     };
