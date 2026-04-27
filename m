From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 27 Apr 2026 21:34:20 +0000
Message-ID: <503858.rc3150313359@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3101144331@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3101144331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3150313359
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -202,7 +202,7 @@ let
>                };
>              }
>            ];
> -        } "_secret" -> { ".example[1].relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }
> +        } "_secret" -> { ".example.1.relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }

It does, I changes its implementation to:

```nix
    genJqSecretsReplacement = genSecretsReplacement {
      generator = toJSON;
      escape_style = "json";
    };
```
