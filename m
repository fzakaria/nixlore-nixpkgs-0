From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: replace lvm2 binary paths
Date: Mon, 06 Oct 2025 16:37:15 +0000
Message-ID: <449150.rc2407362693@nixpkgs.nixlore.dev>
In-Reply-To: <449150.patch.15a863216ef1@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev> <449150.patch.15a863216ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150#discussion_r2407362693
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> @@ -135,6 +140,22 @@ stdenv.mkDerivation rec {
>        zfs = "${zfs}/bin/zfs";
>        zpool = "${zfs}/bin/zpool";
>      })
> +  ]
> +  ++ lib.optionals enableLvm2 [

Instead of replaceVars into a patch, I'd recommend following the existing pattern in postPatch using `substituteInPlace` with `--replace-fail`. It is a bit less fragile (as patches can break) while accomplishing the same thing.
