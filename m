From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: distribute the agent skill
Date: Mon, 03 Aug 2026 12:32:25 +0000
Message-ID: <548750.rc3703873921@nixpkgs.nixlore.dev>
In-Reply-To: <548750.rc3703742272@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev> <548750.rc3703742272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750#discussion_r3703873921
X-GitHub-Login: iainlane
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

Good call, thanks. Switched to a single `install -Dm444` for the known path and dropped the `postInstallCheck`. Rebuilt and the skill still lands at `share/gh-stack/skills/gh-stack/SKILL.md`.
