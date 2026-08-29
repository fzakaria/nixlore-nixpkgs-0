From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: 5.4.1 -> 5.5.0
Date: Sat, 29 Aug 2026 12:44:50 +0000
Message-ID: <557655.rc3886613680@nixpkgs.nixlore.dev>
In-Reply-To: <557655.patch.2fd86ff4546c@nixpkgs.nixlore.dev>
References: <557655@nixpkgs.nixlore.dev> <557655.patch.2fd86ff4546c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557655#discussion_r3886613680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -40,6 +39,29 @@ let
> [...]
> +            src = src.override {
> +              hash = "sha256-DrjI0HlrJhNqrYul3SO0xkkFwjWRn94OgvTA/Z3wv84=";
> +            };
> +          }
> +        );
> +      };
> +    }
> +  );

```suggestion
  python3Packages' = python3Packages.overrideScope (
    self: super: {
      django-treebeard = super.django-treebeard.overridePythonAttrs (
        finalAttrs: { src, ... }: {
          version = "4.8.0";
          src = src.override {
            hash = "sha256-DrjI0HlrJhNqrYul3SO0xkkFwjWRn94OgvTA/Z3wv84=";
          };
        }
      );
    }
  );
```
