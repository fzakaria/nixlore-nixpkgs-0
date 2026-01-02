From: "eldondev" <eldondev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cdesktopenv
Date: Fri, 02 Jan 2026 05:25:59 +0000
Message-ID: <468235.c3704487466@nixpkgs.nixlore.dev>
In-Reply-To: <468235@nixpkgs.nixlore.dev>
References: <468235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468235#issuecomment-3704487466
X-GitHub-Login: eldondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research, I was able to move past this with the following in my configuration.nix:
```
nixpkgs.overlays = [
  (self: super: {
    xinetd = super.xinetd.overrideAttrs (old:  { NIX_CFLAGS_COMPILE = "-std=gnu17"; });
  })
];
```
