From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 20:16:40 +0000
Message-ID: <529920.rc3391245842@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3391245842
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildGoModule,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +lib.extendMkDerivation {
> +  constructDrv = buildGoModule;
> +  extendDrvArgs =


I would also recommend to ignore any attrs via ` that are not required to be exposed to the derivation. So anything that is interpolated into Bash strings and such. This just makes it more flexible as they can be exposed in the future if required, but deleting them (say the builder needs to be changed in a later version) would be a breaking change. So better to just expose as little as possible up front
```suggestion
  constructDrv = buildGoModule;
  excludeDrvArgNames = [ ... ];
  extendDrvArgs =
```
