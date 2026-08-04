From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Tue, 04 Aug 2026 07:21:30 +0000
Message-ID: <548750.rc3710279723@nixpkgs.nixlore.dev>
In-Reply-To: <548750.patch.50d632607e25@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.patch.50d632607e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3710279723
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

@iainlane just to make sure everybody's on the same page, the current consensus is to swap `skills/` and `$pname` in the path:

```suggestion
    install -Dm444 skills/gh-stack/SKILL.md $out/share/skills/gh-stack/gh-stack/SKILL.md
```

Sorry for the back and forth.

I'm approving as-is regardless because at that point it is all just a suggestion towards a possible future standardization.
