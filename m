From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sat, 13 Jun 2026 21:35:51 +0000
Message-ID: <442904.rc3408640471@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3408640471
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +        description = "How to match the fingerprint value: `equals` for exact string match, `regex` for regular expression match.";
> +      };
> +      value = mkOption {
> +        type = nonEmptyStringType;
> +        description = "The value to match against.";
> +      };
> +    };
> +  };

The `env` type is missing. Example:
```yaml
fingerprints:
    - type: env
      key: CHROME_DESKTOP
      operation: equals
      value: vesktop.desktop
```
