From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Mon, 03 Aug 2026 19:21:14 +0000
Message-ID: <548750.rc3707045150@nixpkgs.nixlore.dev>
In-Reply-To: <548750.rc3706862882@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.rc3706862882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3707045150
X-GitHub-Login: SandaruKasa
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

Yeah, maybe `gh-stack` should be duplicated in this case, I'm not too sure. My suggestion was mostly about putting `skills` before `$pname` intead of after, not about a concrete full path.
