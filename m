From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add texinfoFull with Archive::Zip
Date: Thu, 29 Jan 2026 17:33:23 +0000
Message-ID: <485091.rc2742766448@nixpkgs.nixlore.dev>
In-Reply-To: <485091.patch.4a711479e0c6@nixpkgs.nixlore.dev>
References: <485091@nixpkgs.nixlore.dev> <485091.patch.4a711479e0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485091#discussion_r2742766448
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -42,10 +45,16 @@ let
> [...]
> -  pname = "texinfo${optionalString interactive "-interactive"}";
> +  pname =
> +    if full then
> +      "texinfo-full"
> +    else if interactive then
> +      "texinfo-interactive"
> +    else
> +      "texinfo";

`texinfo` and `texinfoInteractive` are referenced multiple times in nixpkgs.
To avoid mass rebuild, adding `texinfoFull` was suggested here: https://github.com/NixOS/nixpkgs/pull/235203#issuecomment-1570816476.
