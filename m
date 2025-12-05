From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Fri, 05 Dec 2025 21:22:30 +0000
Message-ID: <467783.c3618645227@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3618645227
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it didn't work. Crashes.

Using:
```
diff --git a/overlays/default.nix b/overlays/default.nix
index 7673304..5352ac1 100644
--- a/overlays/default.nix
+++ b/overlays/default.nix
@@ -3,11 +3,10 @@
   additions = final: _prev: import ../pkgs final;

   modifications = final: prev: {
-    freecad = prev.freecad.overrideAttrs (oldAttrs: {
-      buildInputs = oldAttrs.buildInputs ++ [
-        # Needed for the Sheet Metal addon
-        prev.python311Packages.networkx
-      ];
-    });
+  freecad = prev.freecad.overrideAttrs (old: {
+    nativeBuildInputs = old.nativeBuildInputs or [] ++ [ prev.wrapGAppsHook3 ];
+    dontWrapGApps = true;
+    qtWrapperArgs = old.qtWrapperArgs or [] ++ [ "\${prev.gappsWrapperArgs[@]}" ];
+  });
   };
 }
```

One quick test is in the Python console of FreeCAD, inspecting the environment variable:
```
>>> import os
>>> print(os.environ.get('XDG_DATA_DIRS'))
```

The gtk3 path is missing... Leading to the crash.
