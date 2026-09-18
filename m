From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.beets-filetote: mark as broken
Date: Fri, 18 Sep 2026 09:42:31 +0000
Message-ID: <564520.patch.daf6ef843cfc@nixpkgs.nixlore.dev>
In-Reply-To: <564520@nixpkgs.nixlore.dev>
References: <564520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564520/commits/daf6ef843cfc7be6710667a90b40a7302189c9ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee614ba525c8e6cdcad89b31ed90a171547d59c6)
---
 pkgs/development/python-modules/beets-filetote/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 857a64f92d29..14a22e234593 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -90,5 +90,7 @@ buildPythonPackage (finalAttrs: {
     ];
     license = lib.licenses.mit;
     inherit (beets-minimal.meta) platforms;
+    # https://github.com/gtronset/beets-filetote/issues/402
+    broken = lib.versionAtLeast beets-minimal.version "2.14.0";
   };
 })
