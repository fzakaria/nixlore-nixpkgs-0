From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: drop
Date: Sun, 09 Nov 2025 20:44:29 +0000
Message-ID: <458774.c3508819055@nixpkgs.nixlore.dev>
In-Reply-To: <458774@nixpkgs.nixlore.dev>
References: <458774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458774#issuecomment-3508819055
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think the problem is no longer really present. It looks like the packages from this PR just don't work together with the pkgs of my system flake when I just pin obs-studio and plugins to the new commit.
(probably a change in NVENC between the two commits?)

I simply pulled the Nix scripts from this PR locally, built them together with my current version of nixpkgs and everything worked as expected. NVENC is still available as a recording option and the browser source now also offers H.264/AVC as an additional codec.

It was not pretty and needs some cleanup but this worked with the scripts from this PR:

Build obs-studio with local nixpkgs
```SH
programs.obs-studio = {
  enable = true;
  package = (
    pkgs.callPackage ./packages/obs-studio/default.nix {
      qtbase = pkgs.kdePackages.qtbase;
      qtsvg = pkgs.kdePackages.qtsvg;
      qtwayland = pkgs.kdePackages.qtwayland;
      wrapQtAppsHook = pkgs.kdePackages.wrapQtAppsHook;
      cef-binary = (pkgs.callPackage ./packages/cef-binary/package.nix { });
    }
  );
  enableVirtualCamera = true;
  plugins = with pkgs.obs-studio-plugins; [
    input-overlay
    obs-backgroundremoval
    obs-gstreamer
    obs-pipewire-audio-capture
    obs-shaderfilter
    obs-vaapi
    obs-vkcapture
  ];
};
```
Therefore, the changes look good to me and I hope this PR can be merged soon.
Very good work! 👍

---

__EDIT:__ Temporary fix for anyone interested until this PR gets merged.

configuration.nix
```NIX
programs.obs-studio =
  let
    # obs-studio with H.264/AVC support in browser plugin
    obs-studio-fixed = (
      builtins.fetchGit {
        url = "https://github.com/NixOS/nixpkgs";
        rev = "e538beb4aca2c075da5ca5824378e037625db2b4";
        shallow = true;
      }
    );
  in
  {
    enable = true;
    package = (
      pkgs.callPackage "${obs-studio-fixed}/pkgs/applications/video/obs-studio/default.nix" {
        cef-binary = (pkgs.callPackage "${obs-studio-fixed}/pkgs/by-name/ce/cef-binary/package.nix" { });
        qtbase = pkgs.kdePackages.qtbase;
        qtsvg = pkgs.kdePackages.qtsvg;
        qtwayland = pkgs.kdePackages.qtwayland;
        wrapQtAppsHook = pkgs.kdePackages.wrapQtAppsHook;
      }
    );
    enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
      input-overlay
      obs-backgroundremoval
      obs-gstreamer
      obs-pipewire-audio-capture
      obs-shaderfilter
      obs-vaapi
      obs-vkcapture
    ];
  };
```
