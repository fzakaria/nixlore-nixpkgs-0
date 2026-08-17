From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloomberb: init at 0.10.4
Date: Mon, 17 Aug 2026 19:55:53 +0000
Message-ID: <553698.rc3798374845@nixpkgs.nixlore.dev>
In-Reply-To: <553698.patch.1e6b6fbefac8@nixpkgs.nixlore.dev>
References: <553698@nixpkgs.nixlore.dev> <553698.patch.1e6b6fbefac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553698#discussion_r3798374845
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gloomberb/package.nix b/pkgs/by-name/gl/gloomberb/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp ./dist/gloomberb $out/bin/gloomberb
> +
> +    runHook postInstall
> +  '';

PR description mentions adding an ad-hoc Darwin `codesign` step (like `opencode`), but this derivation doesn’t perform any codesigning. Either add the `codesign` step for Darwin, or update the PR description to avoid claiming it’s present.
