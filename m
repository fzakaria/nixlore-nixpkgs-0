From: "Giuseppe R." <20145321+poe84it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-with-extensions: fix Extensions selection
Date: Mon, 18 Aug 2025 03:00:32 +0000
Message-ID: <434622.patch.e7d3d9bcd6fb@nixpkgs.nixlore.dev>
In-Reply-To: <434622@nixpkgs.nixlore.dev>
References: <434622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434622/commits/e7d3d9bcd6fbf2dc8ca546089b3e9d74d3634ca6
X-GitHub-Login: poe84it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix `inkscape-with-extension` passing `inkscapeExtension` set to `null`
during `callPackage` invocation to select all the available extensions.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10eb1c12d1ae..a8e089f2f77b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12437,7 +12437,9 @@ with pkgs;
     lcms = lcms2;
   };
 
-  inkscape-with-extensions = callPackage ../applications/graphics/inkscape/with-extensions.nix { };
+  inkscape-with-extensions = callPackage ../applications/graphics/inkscape/with-extensions.nix {
+    inkscapeExtensions = null; # All packaged extensions enabled, if not explicit extension list supplied
+  };
 
   inkscape-extensions = recurseIntoAttrs (
     callPackages ../applications/graphics/inkscape/extensions.nix { }
