From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 20:10:53 +0000
Message-ID: <529920.rc3391214340@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3391214340
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      inherit
> +        pname
> +        version
> +        subPackages
> +        doInstallCheck
> +        versionCheckProgramArg
> +        ;
> +

Don't inherit `pname` and `version`, as `extendMkDerivation` will automatically apply them. Inheriting them messes with positioning (what file derivations are defined in). You only need to apply attrs that have defaults because of dumb Nix semantics. 
```suggestion

      inherit
        subPackages
        doInstallCheck
        versionCheckProgramArg
        ;

```
