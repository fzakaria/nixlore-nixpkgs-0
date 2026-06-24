From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 20:06:45 +0000
Message-ID: <534800.rc3469939745@nixpkgs.nixlore.dev>
In-Reply-To: <534800.rc3464896432@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.rc3464896432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3469939745
X-GitHub-Login: debtquity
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

default checkPhase does not pick up on the tests implemented in upstream repository, but ultimately was able to find a workaround by setting `subPackages = "..."` which then propagated to `checkPhase` and ran the upstream tests.
