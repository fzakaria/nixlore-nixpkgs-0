From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.3.0 -> 1.4.0
Date: Sun, 17 May 2026 19:13:37 +0000
Message-ID: <520316.rc3255332710@nixpkgs.nixlore.dev>
In-Reply-To: <520316.patch.e3f84c878698@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev> <520316.patch.e3f84c878698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316#discussion_r3255332710
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -6,27 +6,27 @@
> [...]
> -  electron_39,
> +  electron_41,
>    nodejs_22,
>    nix-update-script,
>  
>    nodejs ? nodejs_22,
> -  electron ? electron_39,
> +  electron ? electron_41,

Just wanted to say that this does nothing and has been doing nothing.

Since `electron` and `nodejs` are always defined, the defaults specified by `?` never apply.
So this package has been using the default Electron, which is `electron_41` currently.

Either try to come up with a unique name, like `opsc_electron` or just do
```nix
let
  electron = electron_41;
  nodejs = nodejs_22;
in
buildNpmPackage { ... }
```

and when people want to override the package version, they'll have to do `.override { electron_41 = electron_42; }`

---
You could also define the defaults inside `all-packages.nix`, which would provide the cleanest `.override` interface but using `all-packages.nix` is kinda discouraged nowadays.

In any case, I think the `let in` solution is not that bad.
