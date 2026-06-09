From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 09 Jun 2026 19:11:44 +0000
Message-ID: <529920.rc3383192166@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3383192166
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +      apiVersion ? "x5.0",
> +      ...
> +    }@prevAttrs:
> +    let
> +      src = finalAttrs.src;
> +      _ = lib.assertMsg (
> +        src ? repo && src ? owner && src ? githubBase
> +      ) "mk-packer-plugin: fetchFromGitHub is currently the only supported fetcher";

This is a bit strange, it is probably best to just have people pass in args rather than doing a fragile detection based upon GitHub logic. It is also pretty unexpected for derivation builders to do such inspection of repo data as changes are not uncommon. 

It is fairly common to override packages with forks, and this would break pretty trivially with that.
