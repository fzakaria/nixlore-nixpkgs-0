From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Fri, 08 May 2026 10:33:01 +0000
Message-ID: <514306.rc3208073982@nixpkgs.nixlore.dev>
In-Reply-To: <514306.rc3198110867@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.rc3198110867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3208073982
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -49,46 +54,50 @@
> [...]
> -  pythonRelaxDeps = [
> -    "websockets"
> -    "typer"
> +  patches = [
> +    (replaceVars ./version.patch {
> +      inherit (finalAttrs) version;
> +    })
> +  ];

I'm neutral to this, but note that this might lose context.
