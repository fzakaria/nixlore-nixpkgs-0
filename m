From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 20:44:51 +0000
Message-ID: <509595.rc3113562002@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3107655884@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3107655884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113562002
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +          name: {
> +            option = name;
> +            sep = "=";
> +            explicitBool = false;
> +          }
> +        '';
> +      };
> +      flags =

I think we want something like wrappers `package` option which controlls the first element of argv (which is usually the binary to run). Otherwise argv can also be used for positional arguments, which usually come after the flags?
