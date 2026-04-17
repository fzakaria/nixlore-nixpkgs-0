From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 17 Apr 2026 18:47:29 +0000
Message-ID: <503858.rc3102559361@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3101144331@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3101144331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3102559361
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

That’s true but notice this placeholder string is not used as a json path. It just needs to be unique. The python script doing the replacement doesn’t care if it’s valid json it just searches for the string.

In this context, is it worth having the string be valid json?

I’ll add a test and documention for this unlikely edge case of having the placeholder string already existing in the configuration file. Actually better, I’ll make the evaluation throw an error.
