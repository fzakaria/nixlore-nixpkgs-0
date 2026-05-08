From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Fri, 08 May 2026 10:35:18 +0000
Message-ID: <514306.rc3208085489@nixpkgs.nixlore.dev>
In-Reply-To: <514306.rc3198111859@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.rc3198111859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3208085489
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -49,46 +54,50 @@
> [...]
> +    (replaceVars ./version.patch {
> +      inherit (finalAttrs) version;
> +    })
> +  ];
> +
> +  # wanted by hatchling
> +  nativeBuildInputs = [
> +    (writeShellScriptBin "git" "false")

Looks like the problem is in `versioningit`, which probably calls [`ensure_is_repo`](https://github.com/jwodder/versioningit/blob/v3.3.0/src/versioningit/git.py#L159-L160) somewhere and raises the error. I don't see an easy way to patch it because it can cause functional changes to the package.
