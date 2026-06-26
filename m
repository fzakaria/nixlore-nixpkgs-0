From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Fri, 26 Jun 2026 15:03:47 +0000
Message-ID: <528685.rc3482248871@nixpkgs.nixlore.dev>
In-Reply-To: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3482248871
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -143,9 +159,56 @@ in
> [...]
> +                ${pkgs.coreutils}/bin/mkdir "$target"
> +              else
> +                : > "$target"
> +              fi
> +              ${pkgs.util-linux}/bin/mount --bind "$entry" "$target"
> +            done < ${closure}/store-paths
> +            : > "$RUN_NSPAWN_STORE_DIR/.populated"
> +          fi

👎 

Did you put some research into whether the comment and the code make sense?

The limitation (bind-mounts in the _lower_ dir being ignored) isn't about sandbox restrictions, but normal overlayfs behavior.

On top, wouldn't it be easier to just pass through all bind-mounts yo ucare about rather than this bash dance?

That being said, actually we're inconsistent with the QEMU behavior: we cannot modify store-paths that already exist. Yes, that might be an unlikely scenario, but should be at the very least be documented. Probably good enough, not a big fan of more inconsistencies behind the same API though.
