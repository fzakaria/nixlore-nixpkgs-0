From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 04:08:21 +0000
Message-ID: <496404.rc2881684251@nixpkgs.nixlore.dev>
In-Reply-To: <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev> <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#discussion_r2881684251
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +    };

Non-blocking: Would be nice to use versionCheckHook instead of this in nativeBuildInputs, which runs at checkphase to make sure the `--version` is still working. But I might do that in another pr, which would be prefered.
