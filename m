From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-session: 4.1.5-1 -> 4.2.0-1
Date: Mon, 24 Aug 2026 18:28:23 +0000
Message-ID: <556134.rc3846318638@nixpkgs.nixlore.dev>
In-Reply-To: <556134.rc3846270204@nixpkgs.nixlore.dev>
References: <556134@nixpkgs.nixlore.dev> <556134.rc3846270204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556134#discussion_r3846318638
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
> @@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>      neovim-unwrapped
>      procps # for nvim_get_proc() which uses ps(1)
>      util-linux
> +    writableTmpDirAsHomeHook

I might have misread some output / had a fluke remote builder. I'm trying to see if I can find the logs of when I hit the issue. I was doing multiple package set updaters and tons of concurrent builds which can cause some weird issues... 

EDIT: Actually, yeah this was related to the ripped out `dkjson` and this message so i'm going to pull it out. 

```
log: "/homeless-shelter/.local/state/nvimpager/nvim.log" not accessible,
logging to: "nvim.log"
```
