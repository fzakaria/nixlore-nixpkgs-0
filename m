From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Sat, 20 Jun 2026 18:06:45 +0000
Message-ID: <526873.rc3447206509@nixpkgs.nixlore.dev>
In-Reply-To: <526873.rc3338045921@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.rc3338045921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3447206509
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -94,7 +94,16 @@ let
> [...]
> +            {
> +              virtual-root = cfg.nginx.location;
> +              css = "${stripLocation cfg}/cgit.css";
> +              favicon = "${stripLocation cfg}/favicon.ico";
> +              js = "${stripLocation cfg}/cgit.js";
> +              logo = "${stripLocation cfg}/cgit.png";
> +            }
> +            // cfg.settings

Sorry, I apparently missed this response, the solution here is to switch the [settings option type](https://github.com/schnusch/nixpkgs/blob/ba893d1e4381ae28cb8fab82b372c12c13d5f3f6/nixos/modules/services/networking/cgit.nix#L178) to be a submodule (in line with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1)) and using `freeformType = lib.types.attrsOf repeatedSettingType` and declare the options as regular submodule options as per [Example 35. Declaring a type-checked settings attribute](https://nixos.org/manual/nixos/stable/#ex-settings-typed-attrs) from the *nixpkgs* docs.
