From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Thu, 24 Jul 2025 13:01:07 +0000
Message-ID: <425872.rc2228456995@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2226067751@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2226067751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2228456995
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,313 @@
> [...]
> +
> +  startupScript =
> +    cmd:
> +    pkgs.writeScript "booklore-env" ''
> +      #!${lib.getExe pkgs.bash}
> +      ${lib.strings.concatStringsSep "\n" (
> +        lib.attrsets.mapAttrsToList (key: path: "export ${key}=$(cat \"${path}\")") cfg.secretFiles
> +      )}

done
