From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: refactor x86_64-linux to use official sources, add update script
Date: Mon, 01 Sep 2025 08:09:02 +0000
Message-ID: <438810.rc2313208477@nixpkgs.nixlore.dev>
In-Reply-To: <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
References: <438810@nixpkgs.nixlore.dev> <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438810#discussion_r2313208477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update-x86_64.py b/pkgs/by-name/wi/widevine-cdm/update-x86_64.py
> @@ -0,0 +1,139 @@
> [...]
> +
> +def subst_src_hash(file: str, new_hash: str) -> str:
> +    return re.sub(
> +        r'(?m)^(?P<ind>\s*)hash\s*=\s*(?P<q>["\'])(?P<v>[^"\']*)(?P=q)\s*;',
> +        lambda m: f'{m.group("ind")}hash = {m.group("q")}{new_hash}{m.group("q")};',
> +        file,
> +        count=1
> +    )

Is it possible to call nix-update with our values passed in externally?

Feels a bit odd to have this logic in here, nix-update arguably has all this logic somewhere.

If it doesn't support to be run like this, let's document why we need to do it manually, and link to an upstream issue.

cc @Mic92
