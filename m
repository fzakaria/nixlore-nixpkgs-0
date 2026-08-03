From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Mon, 03 Aug 2026 12:10:58 +0000
Message-ID: <548750.rc3703742272@nixpkgs.nixlore.dev>
In-Reply-To: <548750.patch.50d632607e25@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.patch.50d632607e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3703742272
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -30,9 +30,18 @@ buildGoModule (finalAttrs: {
> [...]
> +  '';
> +
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  postInstallCheck = ''
> +    test -f $out/share/gh-stack/skills/gh-stack/SKILL.md
> +  '';

This is a bit of an overkill and an anti-pattern.

If the file to copy is well known, it would be preferable to be explicit in the `postInstall` hook, and omit the check entirely:
```nix
  postInstall = ''
    install -Dm444 skills/gh-stack/SKILL.md $out/share/gh-stack/skills/gh-stack/SKILL.md
  '';
```

> -D                         -- create all leading destination path components

If the file ever moves elsewhere, builds will fail loudly and maintainers will catch it quickly, without needing the extra check.
