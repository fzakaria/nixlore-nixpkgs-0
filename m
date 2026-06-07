From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: force X11 backend by default
Date: Sun, 07 Jun 2026 14:07:00 +0000
Message-ID: <529068.c4642902653@nixpkgs.nixlore.dev>
In-Reply-To: <529068@nixpkgs.nixlore.dev>
References: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068#issuecomment-4642902653
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for contributing to nixpkgs! But I don't think that it's reasonable to add such a default command line argument. 

In terms of implementation, since the extra arguments are applied after those flags gated by `NIXOS_OZONE_WL`, setting `--ozone-platform=x11` will unconditional make the application run under X11/XWayland, no matter whether that environment variable is set, causing breakages and surprise silently.

On the other hand, this change leads to inconsistency between this lx-music-desktop and other Electron applications. `NIXOS_OZONE_WL` is already a widely used way of switching the backend between X11 and Wayland, and it's not justified to add an extra mechanism for this use case. More fine-grained approaches can be employed to forcibly use the X11 backend. For example, you can use the following nix expression to wrap the application and achieve the same goal without completely rebuilding the full package:

```nix
pkgs.symlinkJoin {
  name = "lx-music-desktop-wrapped";
  paths = [ pkgs.lx-music-desktop ];
  buildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/lx-music-desktop \
      --unset NIXOS_OZONE_WL \
      --add-flags "--ozone-platform=x11"
  '';
};
```

On issues regarding Electron's compatibility for Wayland, in my opinion, they should be resolved by upstreams. Nixpkgs is not supposed to employ such workarounds for users by default, as disabling those workarounds are harder than enabling them, and an cheap workaround was already suggested above.
