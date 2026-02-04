From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pretalx: Add support for secrets
Date: Wed, 04 Feb 2026 14:44:41 +0000
Message-ID: <486936.rc2764387164@nixpkgs.nixlore.dev>
In-Reply-To: <486936.patch.188bcbd94981@nixpkgs.nixlore.dev>
References: <486936@nixpkgs.nixlore.dev> <486936.patch.188bcbd94981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486936#discussion_r2764387164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -53,6 +53,13 @@ in
>        '';
>      };
>  
> +    environmentFiles = lib.mkOption {
> +      description = "Environment files to load into pretalx";

```suggestion
      description = ''
        Environment files that allow passing secret configuration values.
        
        Each line must follow the `PRETALX_SECTION_KEY=value` pattern.
      '';
```
