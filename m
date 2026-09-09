From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.beets-filetote: mark as broken
Date: Wed, 09 Sep 2026 15:47:21 +0000
Message-ID: <561639.patch.ee614ba525c8@nixpkgs.nixlore.dev>
In-Reply-To: <561639@nixpkgs.nixlore.dev>
References: <561639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561639/commits/ee614ba525c8e6cdcad89b31ed90a171547d59c6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beets-filetote/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index ce8ced132f73..944193a9cea4 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -56,5 +56,7 @@ buildPythonPackage (finalAttrs: {
     ];
     license = lib.licenses.mit;
     inherit (beets-minimal.meta) platforms;
+    # https://github.com/gtronset/beets-filetote/issues/402
+    broken = lib.versionAtLeast beets-minimal.version "2.14.0";
   };
 })
