From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 15:32:31 +0000
Message-ID: <461881.rc3328941014@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328941014
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      gamemodeSupport
> +      enableLTO
> +      ;
> +  };
> +in
> +symlinkJoin {
> +  name = "polymc";
> +  inherit (polymc) version meta;

Instead of inheriting all of `meta`, it's better practice to inherit the relevant attrs into a new `meta`.

```nix
meta = {
  inherit (polymc.meta)
    homepage
    downloadPage
    changelog
    description
    longDescription
    platforms
    license
    maintainers
    ;
};
```

This avoids accidentally also inheriting `meta.position` (for example), which would result in [NixOS Search](https://search.nixos.org/) linking this wrapper package to the unwrapped package's source code.

You may also consider the wrapper package defining its own `meta.platforms` list; I'm not sure if `symlinkJoin` works on windows, for example (I've never tested any nix packages on Windows, so I have no idea).

(Sorry I didn't spot this earlier, I know multiple rounds of review fixing small details aren't fun)
