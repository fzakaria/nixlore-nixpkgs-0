From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesnap: 0.10.9 -> 0.12.10
Date: Fri, 24 Oct 2025 10:20:41 +0000
Message-ID: <452545.rc2459689115@nixpkgs.nixlore.dev>
In-Reply-To: <452545.patch.a873d826836e@nixpkgs.nixlore.dev>
References: <452545@nixpkgs.nixlore.dev> <452545.patch.a873d826836e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452545#discussion_r2459689115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codesnap/package.nix b/pkgs/by-name/co/codesnap/package.nix
> @@ -4,25 +4,32 @@
> [...]
>    cargoBuildFlags = [
>      "-p"
>      "codesnap-cli"
>    ];
> -  cargoTestFlags = cargoBuildFlags;
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
> +
> +  OPENSSL_NO_VENDOR = true;

```suggestion
  env.OPENSSL_NO_VENDOR = true;
```
(nit, for next update)
