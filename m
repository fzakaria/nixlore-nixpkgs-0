From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weewx,nixos/weewx: init at 5.6.0, init module
Date: Sun, 01 Nov 2026 09:17:15 +0000
Message-ID: <580566.rc4434880113@nixpkgs.nixlore.dev>
In-Reply-To: <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
References: <580566@nixpkgs.nixlore.dev> <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580566#discussion_r4434880113
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/weewx.nix b/nixos/modules/services/home-automation/weewx.nix
> @@ -0,0 +1,242 @@
> [...]
> +          if [ -d "$skin_dir" ]; then
> +            skin_name=$(${pkgs.coreutils}/bin/basename "$skin_dir")
> +            ln -sfn -T "$skin_dir" "/var/lib/weewx/skins/$skin_name"
> +          fi
> +        done
> +        ${lib.concatStringsSep "\n" (
> +          lib.mapAttrsToList (name: path: ''
> +            ln -sfn -T ${lib.escapeShellArg "${path}"} "/var/lib/weewx/skins/${lib.escapeShellArg name}"

`lib.escapeShellArg name` is placed inside double quotes here, so names containing spaces end up with literal single quotes in the symlink name. Reproduced this with `skin with space`.

Could we escape the entire destination path instead? The same applies to `userModules` here.
