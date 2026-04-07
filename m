From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 17:03:25 +0000
Message-ID: <507648.rc3046646098@nixpkgs.nixlore.dev>
In-Reply-To: <507648.rc3046576836@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev> <507648.rc3046576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#discussion_r3046646098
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

from examples:

```
escapeShellArg "esc'ape\nme"
=> "'esc'\\''ape\nme'"
```

i dont think escapeShellArg is adequate here because it quotes around stuff whereas here we want to escape certain characters like so

```
lib.replaceStrings [ "\\" "\n" "\"" ] [ "\\\\" "\\n" "\\\"" ] "esc'ape\nme"
=> "esc'ape\\nme"
```
