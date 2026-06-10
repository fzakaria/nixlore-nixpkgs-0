From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: remove functor.wrapped after deprecation phase
Date: Wed, 10 Jun 2026 16:19:02 +0000
Message-ID: <510713.rc3389831717@nixpkgs.nixlore.dev>
In-Reply-To: <510713.patch.0cb9aa055ccb@nixpkgs.nixlore.dev>
References: <510713@nixpkgs.nixlore.dev> <510713.patch.0cb9aa055ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510713#discussion_r3389831717
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1015,36 +1015,17 @@ let
> [...]
> -                  inherit loc;
> -                };
> -              };
> -            };
> -
>            typeSet =
>              if opt.options ? type then
>                if res ? type then

We can turn these two lines into `if opt.options ? type && res.type` now, since if either is false, we just return `{ }`.
