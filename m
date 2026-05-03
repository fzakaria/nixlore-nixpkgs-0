From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sun, 03 May 2026 09:22:52 +0000
Message-ID: <515926.rc3177903571@nixpkgs.nixlore.dev>
In-Reply-To: <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177903571
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  cargoHash = "sha256-fadjOtfB8bFuhTN9mAmi2A526boW7Aje39IBjdxszok=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installManPage docs/*
> +  '';

```suggestion
  nativeBuildInputs = [
    installShellFiles
    scdoc
  ];

  postBuild = ''
    scdoc < docs/nixfmt.1.scd > nixfmt.1
  '';

  postInstall = ''
    installManPage nixfmt.1
  '';
```
We need to generate the manpage first. See the upstream package: https://github.com/Mic92/nixfmt-rs/blob/main/nix/package.nix.
