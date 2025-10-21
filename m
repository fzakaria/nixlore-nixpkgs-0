From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 11:30:03 +0000
Message-ID: <437073.rc2447799469@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446879992@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446879992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2447799469
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +                to = "websecure";
> +              };
> +            };
> +            "websecure" = {
> +              address = ":443";
> +              asDefault = true;
> +            };
> +          };

`literalExpression` is only truly necessary if we're writing Nix code inside a string. For example, these are equivalent:
```nix
{
  example = {
    entryPoints = {
      "web" = {
        address = ":80";
        http.redirections.entryPoint = {
          permanent = true;
          scheme = "https";
          to = "websecure";
        };
      };
      "websecure" = {
        address = ":443";
        asDefault = true;
      };
    };
  };

  exampleAsString = literalExpression ''
    {
      entryPoints = {
        "web" = {
          address = ":80";
          http.redirections.entryPoint = {
            permanent = true;
            scheme = "https";
            to = "websecure";
          };
        };
        "websecure" = {
          address = ":443";
          asDefault = true;
        };
      };
    }
  '';
}
```
This allows us to add comments in the code if necessary.
