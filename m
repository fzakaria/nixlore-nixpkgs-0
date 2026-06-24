From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 06:06:09 +0000
Message-ID: <534800.rc3464896432@nixpkgs.nixlore.dev>
In-Reply-To: <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3464896432
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-talos/package.nix b/pkgs/by-name/or/ory-talos/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  '';
> +  __darwinAllowLocalNetworking = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    go test ./... \
> +      -skip=^${builtins.concatStringsSep "$|^" skippedTests}$
> +    runHook postCheck
> +  '';

We could just use `checkFlags` here instead I think https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vespa-cli/package.nix#L36
