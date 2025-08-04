From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 18:00:10 +0000
Message-ID: <426493.rc2252231233@nixpkgs.nixlore.dev>
In-Reply-To: <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252231233
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,166 @@
> [...]
> +          inherit (config.services.opkssh.providers.google) issuer;
> +        }
> +        {
> +          user = "bob";
> +          principal = "repo:NixOs/nixpkgs:environment:production";
> +          inherit (config.services.opkssh.providers.github) issuer;
> +        }
> +      ];

```suggestion
      example = lib.literalExpression ''
        # This example refers to values in the providers example
        # adjust your expressions as necessary
        [
          {
            user = "alice";
            principal = "alice@gmail.com";
            inherit (config.services.opkssh.providers.google) issuer;
          }
          {
            user = "bob";
            principal = "repo:NixOs/nixpkgs:environment:production";
            inherit (config.services.opkssh.providers.github) issuer;
          }
        ];
      '';
```

Since there's real nix that want's resolve the values in `config` (rather than just a simple object) in the example it's breaking things. `literalExpression` & feeding it a string of the nix is the best way to end up with a nice example when the manual is built.

Also added a comment to avoid confusion incase people don't understand the origin of those values.
