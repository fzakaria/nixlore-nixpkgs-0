From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Thu, 22 Jan 2026 11:34:36 +0000
Message-ID: <479102.rc2716528127@nixpkgs.nixlore.dev>
In-Reply-To: <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev> <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#discussion_r2716528127
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "${finalAttrs.pname} version";
> +      version = "v${finalAttrs.version}";
> +    };
> +    updateScript = nix-update-script { };

No need for specifying an update script for such standard and trivial packages.
