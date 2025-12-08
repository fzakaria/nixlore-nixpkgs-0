From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Mon, 08 Dec 2025 00:16:38 +0000
Message-ID: <467783.c3623894842@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3623894842
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing without using my overlay. Confirmed does NOT work.

```
diff --git a/home-manager/jt14.nix b/home-manager/jt14.nix
index b0c843e..632d39b 100644
--- a/home-manager/jt14.nix
+++ b/home-manager/jt14.nix
@@ -39,7 +34,11 @@
     devenv
     discord
     element-desktop
-    freecad
+    (pkgs.freecad.overrideAttrs (old: {
+      nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ pkgs.wrapGAppsHook3 ];
+      dontWrapGApps = true;
+      qtWrapperArgs = old.qtWrapperArgs or [ ] ++ [ "\${gappsWrapperArgs[@]}" ];
+    }))
     unstable.freetube
     graphviz
     kicad
```

Can test further since I can launch with this workaround from the CLI:
```
XDG_DATA_DIRS="$(realpath $(nix eval --raw nixpkgs#gtk3)/share/gsettings-schemas/*):$XDG_DATA_DIRS" freecad
```
