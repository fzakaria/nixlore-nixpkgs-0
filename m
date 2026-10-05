From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 05 Oct 2026 16:31:59 +0000
Message-ID: <570566.rc4186348891@nixpkgs.nixlore.dev>
In-Reply-To: <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev> <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#discussion_r4186348891
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -337,11 +304,15 @@ in
> [...]
> +        metaWrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers-meta.XXXXXXXXXX)
> +        chmod a+rx "$metaWrapperDir"
>  
>          ${lib.concatStringsSep "\n" mkWrappedPrograms}
>  
> +        wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
> +        ${lib.getExe' pkgs.util-linux.mount "mount"} -t overlay overlay -o "lowerdir=$metaWrapperDir::${builtins.storeDir},ro" "$wrapperDir"
> +        # rm --force --recursive "$metaWrapperDir"

I have not yet figured out how to clean up the meta once we are done with it.
