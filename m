From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 23 Jul 2025 16:09:45 +0000
Message-ID: <425872.rc2226067751@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2226067751
X-GitHub-Login: jackrosenberg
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

Nit:
```suggestion
      ${lib.concatMapAttrsStringSep "\n" (key: path: "export ${key}=$(cat \"${path}\")") cfg.secretFiles}
```
