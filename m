From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: quote is-packaged-app path
Date: Sat, 30 May 2026 16:09:22 +0000
Message-ID: <525999.rc3328981253@nixpkgs.nixlore.dev>
In-Reply-To: <525999.patch.a2e905224c8d@nixpkgs.nixlore.dev>
References: <525999@nixpkgs.nixlore.dev> <525999.patch.a2e905224c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525999#discussion_r3328981253
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -413,7 +413,7 @@ let
>            done
>  
>            # Disable update checks
> -          touch $out/${libDir}/is-packaged-app
> +          touch "$out/${libDir}/is-packaged-app"

It'd be even more robust to do
```suggestion
          touch "$out"/${lib.escapeShellArg libDir}/is-packaged-app
```
in case `libDir` ever contained other shell-syntax (like escape sequences, variable de-reference, or `` ` ` ``/`$( )` command substitution)
