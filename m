From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: force GDK_BACKEND=x11 to fix unresponsive UI on Wayland
Date: Mon, 06 Jul 2026 20:09:41 +0000
Message-ID: <509657.c4897172467@nixpkgs.nixlore.dev>
In-Reply-To: <509657@nixpkgs.nixlore.dev>
References: <509657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509657#issuecomment-4897172467
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey — I hit what looks like a similar Wayland issue: on my display the UI rendered as tiny, overlapping, unreadable text, totally unusable. Turned out the root cause was a missing `gsettings-desktop-schemas` in `buildInputs`: `wrapGAppsHook3` only picks up GSettings schemas from `buildInputs`, so without it GTK can't read `org.gnome.desktop.*` (scaling, file chooser…). Adding it fixed the rendering for me **without** needing `GDK_BACKEND=x11`/XWayland.

I opened #539063 with the one-line fix — feel free to test whether it also resolves your case!

If you want to try it right now without rebuilding OrcaSlicer, this overlay wraps the existing binary instantly:

```nix
(pkgs.symlinkJoin {
  name = "orca-slicer-wrapped";
  paths = [ pkgs.orca-slicer ];
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/orca-slicer \
      --prefix XDG_DATA_DIRS : "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
  '';
})
```
