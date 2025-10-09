From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Thu, 09 Oct 2025 15:56:14 +0000
Message-ID: <448026.rc2417235821@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2417235821
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,144 @@
> [...]
> +                type = types.str;
> +                description = "Member's site URL";
> +              };
> +            };
> +          }
> +        );
> +        description = "List of members in the webring";
> +      };

Should `username` should be a unique id? Would it be better to enforce it by using attrs instead of a list? Or is the order of members important here, since it's a webring?

```suggestion
      members = mkOption {
        type = types.attrsOf types.str;
        description = "List of members in the webring";
        example = {
          "user-a" = "https://example.org";
          "user-b" = "https://example2.org";
        };
      };
```
