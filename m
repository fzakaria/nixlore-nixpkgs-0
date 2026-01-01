From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 14:58:30 +0000
Message-ID: <475894.rc2656412027@nixpkgs.nixlore.dev>
In-Reply-To: <475894.patch.b4fef8d828d3@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev> <475894.patch.b4fef8d828d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#discussion_r2656412027
X-GitHub-Login: Prince213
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

```suggestion
    $out/bin/tlpctl --help 2>&1 |\
      grep -q 'g-io-error-quark: Could not connect: No such file or directory'
```
