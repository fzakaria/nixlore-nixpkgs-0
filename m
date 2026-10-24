From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Sat, 24 Oct 2026 11:22:36 +0000
Message-ID: <577256.rc4366970726@nixpkgs.nixlore.dev>
In-Reply-To: <577256.rc4346792726@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev> <577256.rc4346792726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256#discussion_r4366970726
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1051,74 +1047,85 @@ let
> [...]
> -        in
> -        if bothHave "default" || bothHave "example" || bothHave "description" || bothHave "apply" then
> -          # Keep in sync with the same error above!
> -          throw
> -            "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
> -        else
> +    loc: opts:
> +    # The fold below, without its merge work, for an option declared once.

fixed :)
