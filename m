From: "m0rphism" <m0rphism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Fri, 09 Jan 2026 01:21:02 +0000
Message-ID: <474601.c3726650384@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#issuecomment-3726650384
X-GitHub-Login: m0rphism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've implemented the changes now.
> 
> mpv-unwrapped.wrapper got deprecated, but I can't add it to aliases.nix because of "Alias mpv-wrapper is still in all-packages.nix". I didn't find more packages that use this except of svp. I'm still not sure about darwin.

Simply using `mpv.override` instead of `mpv-unwrapped.wrapper`, as suggested by the deprecation warning, does not seem to be enough in all cases. In particular, it does not work for replacing `ffmpeg` with `ffmpeg-full` as described in the [wiki](https://wiki.nixos.org/wiki/MPV#Error,_unknown_format):
```nix
pkgs.mpv-unwrapped.wrapper {
  mpv = pkgs.mpv-unwrapped.override {
    ffmpeg = pkgs.ffmpeg-full;
  };
}
```

Changing this code as suggested causes evaluation to fail, as the `mpv` attribute on the second line is an unexpected argument.

Is there a new way of replacing `ffmpeg` with `ffmpeg-full`?
