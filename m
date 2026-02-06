From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 22:17:33 +0000
Message-ID: <485453.rc2776235774@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2776235774
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +        options = {
> +          input = mkConsumerOptions inputDefaults;
> +
> +          output = mkProviderOptions { } // {
> +            visible = "shallow";
> +          };
> +        };
> +      };

```nix
      mkConsumer = inputDefaults:
        lib.setDefaultModuleLocation modulePath {
          input = mkConsumerOptions inputDefaults;

          output = mkProviderOptions { } // {
            visible = "shallow";
          };
        };
```
