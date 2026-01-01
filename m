From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 15:08:15 +0000
Message-ID: <475894.rc2656419374@nixpkgs.nixlore.dev>
In-Reply-To: <475894.rc2656412027@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev> <475894.rc2656412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#discussion_r2656419374
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlp-pd/package.nix b/pkgs/by-name/tl/tlp-pd/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # The program will error out but at least we are not missing python deps
> +    ($out/bin/tlpctl --help 2>&1 || true) |\
> +      grep -q 'g-io-error-quark: Could not connect: No such file or directory'

It will error out because it tries to connect to dbus and fails. However, if it throws this error, we can at least know the python import part doesn't have any problems.
