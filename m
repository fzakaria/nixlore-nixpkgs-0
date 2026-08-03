From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Mon, 03 Aug 2026 19:06:57 +0000
Message-ID: <548750.rc3706957987@nixpkgs.nixlore.dev>
In-Reply-To: <548750.rc3706862882@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.rc3706862882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3706957987
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -30,6 +30,10 @@ buildGoModule (finalAttrs: {
>      "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
>    ];
>  
> +  postInstall = ''
> +    install -Dm444 skills/gh-stack/SKILL.md $out/share/gh-stack/skills/gh-stack/SKILL.md

Good catch, looks like I got the order wrong in my review.

Could you please justify the path you suggested though?
#547426 points at a preference for `$out/share/skills/$pname`. By that rule, the path should possibly be `$out/share/skills/gh-stack/gh-stack/SKILL.md`?
- `pname == gh-stack`
- the skill is also named `gh-stack` (some packages may ship multiple skills with completely arbitrary names)
