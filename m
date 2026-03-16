From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] better-screenshots: init at 0.1.3
Date: Mon, 16 Mar 2026 23:22:02 +0000
Message-ID: <497659.rc2943527044@nixpkgs.nixlore.dev>
In-Reply-To: <497659.patch.f194eab6379e@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev> <497659.patch.f194eab6379e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659#discussion_r2943527044
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python3Packages.pillow
> +    python3Packages.toml
> +    python3Packages.pyyaml
> +    python3Packages.requests
> +  ];
> +
> +  doCheck = false;
> +

From [the repo's derivation](https://github.com/snhsish/better-screenshots/blob/9325f2db5d869af2c9979d5dc7edc170f9fbbc86/pkgs/applications/misc/better-screenshots/default.nix#L41)
```suggestion
  postInstall = ''
    wrapProgram $out/bin/better-screenshots \
      --prefix PATH : "${lib.makeBinPath [ grim slurp wl-clipboard ]}"
  '';
```
