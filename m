From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typer: 0-unstable-2023-02-08 -> 0-unstable-2024-05-25
Date: Mon, 19 Jan 2026 04:40:36 +0000
Message-ID: <474654.rc2703189236@nixpkgs.nixlore.dev>
In-Reply-To: <474654.patch.95bc08e36ffd@nixpkgs.nixlore.dev>
References: <474654@nixpkgs.nixlore.dev> <474654.patch.95bc08e36ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474654#discussion_r2703189236
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typer/package.nix b/pkgs/by-name/ty/typer/package.nix
> @@ -22,6 +23,8 @@ buildGoModule {
>      "-w"
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

`unstableGitUpdater` does not bump `vendorHash`. I recommend using `nix-update-script` for go packages.


```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```

ref: https://github.com/NixOS/nixpkgs/pull/420100
