From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: 0.28.0 -> 0.32.0
Date: Mon, 11 May 2026 10:56:35 +0000
Message-ID: <485360.rc3218309835@nixpkgs.nixlore.dev>
In-Reply-To: <485360.rc3216844917@nixpkgs.nixlore.dev>
References: <485360@nixpkgs.nixlore.dev> <485360.rc3216844917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485360#discussion_r3218309835
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -32,7 +33,12 @@ let
> [...]
>    pname = "tabby";
> -  version = "0.28.0";
> +  version = "0.32.0";
> +
> +  swaggerUiSrc = fetchurl {
> +    url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.14.zip";
> +    hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
> +  };

I think the correct approach if my understand is correct is to use `cargoPatches` to add the vendored feature to `utoipa-swagger-ui`.

Info from https://github.com/TabbyML/tabby/issues/4277
