From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 11 Feb 2026 20:08:08 +0000
Message-ID: <441878.rc2795262756@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2795262756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -324,6 +345,28 @@ in
>        '';
>      };
>  
> +    customThemes = mkOption {
> +      type = types.listOf types.package;

```suggestion
      type = types.listOf (
        types.addCheck types.package (package: package.isHomeAssistantTheme or false)
        // {
          name = "home-assistant-themes";
          description = "packages that are a Home Assistant themes";
        }
      );
```

And check for the attribute. Not sure what we need `name` for. 🤔

This is similar to what we have for custom components.
