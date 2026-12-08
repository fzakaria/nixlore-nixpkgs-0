From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: do not write .version-suffix anymore
Date: Tue, 08 Dec 2026 06:36:20 +0000
Message-ID: <598937.rc4836880185@nixpkgs.nixlore.dev>
In-Reply-To: <598937.patch.a2e17d7cb20c@nixpkgs.nixlore.dev>
References: <598937@nixpkgs.nixlore.dev> <598937.patch.a2e17d7cb20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598937#discussion_r4836880185
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -100,7 +100,28 @@ in
> [...]
> +          if (suffix == "pre-git" || lib.hasPrefix ".git." suffix) && rev != null then
> +            # 12 characters is sufficient for Linux kernel with 875k commits in
> +            # 2019, it should be sufficient for us too.
> +            # https://git-scm.com/book/en/v2/Git-Tools-Revision-Selection#Short-SHA-1
> +            ".git.${lib.substring 0 12 rev}"
> +          else
> +            suffix;
> +        defaultText = literalExpression ''

I think we can drop this since the option is marked internal.
