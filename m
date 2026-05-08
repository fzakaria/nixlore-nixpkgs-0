From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 15:07:15 +0000
Message-ID: <517991.rc3209545448@nixpkgs.nixlore.dev>
In-Reply-To: <517991.r4253214478@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.r4253214478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3209545448
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -194,21 +194,21 @@ let
> [...]
> +              poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
> +            fi
> +            if poolImported "${pool}"; then
> +            ${lib.optionalString config.boot.initrd.clevis.enable (
> +              lib.concatMapStringsSep "\n" (
> +                elem: "clevis decrypt < /etc/clevis/${elem}.jwe | zfs load-key -L prompt ${elem} || true "
> +              ) (lib.filter (p: (lib.elemAt (lib.splitString "/" p) 0) == pool) clevisDatasets)
> +            )}

As long as we're doing indentation fixes: It's only the last five of these lines that needed to be indented. The problem was just that indentation wasn't introduced after the `if poolImported "${pool}"; then` until the next line below.
