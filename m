From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 11:23:23 +0000
Message-ID: <466777.rc2576682840@nixpkgs.nixlore.dev>
In-Reply-To: <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2576682840
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "BASEDIR=$(out)"
> +    "CFGDIR=.config/mvoice"
> +    "DEBUG=false"
> +    "USE44100=false"
> +    "USE_DHT=true"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid `with lib;`, rather explicitly use `lib.licenses.gpl3Plus` and such.
`maintainers = with lib.maintainers; [ juliabru ];` would be acceptable, but so is `maintainers = [ lib.maintainers.juliabru ];`.
