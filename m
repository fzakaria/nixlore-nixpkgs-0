From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: add support for aliases
Date: Sat, 13 Jun 2026 22:53:38 +0000
Message-ID: <524628.rc3408721206@nixpkgs.nixlore.dev>
In-Reply-To: <524628.patch.b87e5beca208@nixpkgs.nixlore.dev>
References: <524628@nixpkgs.nixlore.dev> <524628.patch.b87e5beca208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524628#discussion_r3408721206
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -127,6 +127,38 @@ let
> [...]
> +    in
> +    pkgs.writeText "fc-53-user-aliases.conf" ''
> +      <?xml version='1.0'?>
> +      <!DOCTYPE fontconfig SYSTEM 'urn:fontconfig:fonts.dtd'>
> +      <fontconfig>
> +
> +
> +        ${lib.concatStringsSep "" (lib.mapAttrsToList mkAliasBlock cfg.aliases)}

```suggestion
        ${lib.concatStrings (lib.mapAttrsToList mkAliasBlock cfg.aliases)}
```
