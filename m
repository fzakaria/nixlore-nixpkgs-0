From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 17:32:04 +0000
Message-ID: <507648.rc3046793969@nixpkgs.nixlore.dev>
In-Reply-To: <507648.rc3046576836@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev> <507648.rc3046576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#discussion_r3046793969
X-GitHub-Login: tilpner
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

I realise it escapes differently, but that's okay, even if it can look a bit weird in the output file.

It would be unintuitive for `environment.variables` to escape some, but not all, shell metacharacters. What about e.g. ```environment.variables.FOO = "`id`";```? `lib.escapeShellArg` is battle-tested, and additional special methods for escaping in shell contexts need some reason for existing.
