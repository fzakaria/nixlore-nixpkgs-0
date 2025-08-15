From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 13:44:09 +0000
Message-ID: <433895.rc2279018445@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2278869007@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2278869007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2279018445
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rustPlatform.bindgenHook
> +    polkit
> +  ];
> +
> +  propagatedUserEnvPkgs = [ polkit ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/E-IMZO-Manager \

If I understood you correctly, you mean, replacing `wrapProgram` with this?:

```bash
    gappsWrapperArgs+=(
      --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
    )
```
