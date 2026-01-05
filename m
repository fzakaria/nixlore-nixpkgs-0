From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 02:10:34 +0000
Message-ID: <476561.rc2660117552@nixpkgs.nixlore.dev>
In-Reply-To: <476561.patch.df64d9297ce3@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev> <476561.patch.df64d9297ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#discussion_r2660117552
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -17,6 +18,10 @@ buildNpmPackage rec {
>      hash = "sha256-zERwrvioPwGm/351kYuK9S3uOrrzs/6OFPRdNSSr7Tc=";
>    };
>  
> +  # Building against nodejs-24 is not yet supported by upstream.
> +  # https://github.com/microsoft/inshellisense/issues/369
> +  nodejs = pkgs.nodejs_20;

```suggestion
  nodejs = nodejs_20;
```

P.S. Node 20 goes EOL in a few months. It seems to build fine with Node 22, but with an unsupported engine warning for @microsoft/tui-test@0.0.1-rc.5.
