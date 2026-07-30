From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: use $pname variable in postInstall script
Date: Thu, 30 Jul 2026 22:05:43 +0000
Message-ID: <547525.rc3686565653@nixpkgs.nixlore.dev>
In-Reply-To: <547525.patch.0d5d53914235@nixpkgs.nixlore.dev>
References: <547525@nixpkgs.nixlore.dev> <547525.patch.0d5d53914235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547525#discussion_r3686565653
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    postInstall = ''
> -    install -Dm444 SKILL.md -t $out/share/herdr/skills/herdr
> +    install -Dm444 SKILL.md -t $out/share/$pname/skills/herdr

Why use `$pname` once, but not twice?

Not a suggestion, I simply don't know 
what's best here. 


```suggestion
    install -Dm444 SKILL.md -t $out/share/$pname/skills/$pname
```
