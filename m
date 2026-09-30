From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Wed, 30 Sep 2026 14:36:04 +0000
Message-ID: <568617.rc4145813309@nixpkgs.nixlore.dev>
In-Reply-To: <568617.rc4145614446@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev> <568617.rc4145614446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#discussion_r4145813309
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # Avoid versionCheckHook because displaying the version requires the gh command.
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    "$out/bin/${finalAttrs.meta.mainProgram}" --help
> +    runHook postInstallCheck
> +  '';
> +  doInstallCheck = true;

Sorry for the noise, but this PR is still a draft.

Please keep it in draft for a few hours or days. I think setting the version in this package is important because it outputs the schema version in `--json`.
I am updating this PR locally with a patch for the version string. But another issue is how to test it. This package does not show the version in `--help` and does not have `--version` flag.
Also, even if I put empty workflow files in `passthru.tests`, it fails with auth token not found error for host github.com
