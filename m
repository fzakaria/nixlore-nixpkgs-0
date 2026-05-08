From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 15:40:59 +0000
Message-ID: <517991.rc3209728227@nixpkgs.nixlore.dev>
In-Reply-To: <517991.r4253214478@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.r4253214478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3209728227
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -340,6 +375,16 @@ in
> [...]
> +        default = [ ];
> +        internal = true;
> +        description = ''
> +          Pools that need to be imported in initrd for tzpfms key unlock.
> +          Set by boot.initrd.tzpfms module.
> +        '';
> +      };
> +

A way to tell the ZFS module that a pool should be opened in stage 1 (or, more accurately, a dataset should be decrypted in stage 1) despite it not being `neededForBoot` makes sense to me in the context of using TPM-bound keys, since there's good reasons to bind secrets to the stage 1 boot phase specifically. But I don't think that's strictly a tzpfms thing, so I'd probably make this more generically named and probably not marked `internal`. Might even make more sense for it to be a list of datasets to decrypt in stage 1 so the others can be done in stage 2; though I'm less sure on that part.
