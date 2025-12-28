From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 23:49:41 +0000
Message-ID: <474601.rc2650000269@nixpkgs.nixlore.dev>
In-Reply-To: <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2650000269
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix

```suggestion
  } // (lib.optionalAttrs config.allowAliases {
    wrapper =
      let
        mpv' = mpv;
      in
      {
        mpv,
        extraMakeWrapperArgs ? [ ],
        youtubeSupport ? true,
        scripts ? [ ],
        extraUmpvWrapperArgs ? [ ],
      }:
      lib.warn "mpv-unwrapped.wrapper has been replaced with mpv.override" mpv'.override {
        mpv-unwrapped = mpv;
        inherit
          extraMakeWrapperArgs
          youtubeSupport
          scripts
          extraUmpvWrapperArgs
          ;
      }; # added 2025-12-28
  });
```

and add `mpv` to the call args at the top of this file. i can take care of removing this alias after the next release cut. there's precedent for passthru aliases in e.g. pkgs/by-name/gr/greetd/package.nix, although this one _is_ unique in being a function.
