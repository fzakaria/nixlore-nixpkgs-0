From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 18:36:51 +0000
Message-ID: <507648.rc3047125371@nixpkgs.nixlore.dev>
In-Reply-To: <507648.rc3046576836@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev> <507648.rc3046576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#discussion_r3047125371
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -26,7 +26,23 @@ let
>        ];
>  
>        exportVariables = lib.mapAttrsToList (
> -        n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
> +        n: v:
> +        ''export ${n}="${
> +          lib.concatStringsSep ":" (

ahh ok i see your point - sorry for misunderstanding

and for lists the list would go through `escapeShellArg` after concatenation?
i mean id just call escapeShellArg after concatenation and not quote the entire string?

is it ok if it works that way now? because now i realized this is more breaking than i anticipated 😅
id change the release notes too to be a bit more precise
