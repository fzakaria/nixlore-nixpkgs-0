From: "sevenpkgs" <sevenpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwm
Date: Sun, 14 Sep 2025 12:14:56 +0000
Message-ID: <442855.c3289494715@nixpkgs.nixlore.dev>
In-Reply-To: <442855@nixpkgs.nixlore.dev>
References: <442855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442855#issuecomment-3289494715
X-GitHub-Login: sevenpkgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Adding it as a build input worked!
However I'm curious as to why this wasn't a problem for almost a year, and suddenly I have to manually add it an an input? I'm keeping the issue open, let me know if I should close the issue though.
Thanks for the help!

edit: nevermind, doing that didn't add any patches. I'll try tinkering around in the meanwhile.

another edit: The following code fixed it, although quite ugly.

```nix
  services.xserver.windowManager.dwm.package = pkgs.dwm.overrideAttrs (oldAttrs: {
    buildInputs = (oldAttrs.buildInputs or []) ++ [pkgs.xorg.libxcb];
    patches = [
      ./path/to/patches/dwm-swallow-6.3.diff
      # ... more patches ... #
    ];
    postPatch = ''
      cp ${./dwm/config.h} config.h
    '';
  });
```
