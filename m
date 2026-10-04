From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Sun, 04 Oct 2026 10:51:26 +0000
Message-ID: <568617.rc4177175150@nixpkgs.nixlore.dev>
In-Reply-To: <568617.rc4145614446@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev> <568617.rc4145614446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#discussion_r4177175150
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

I waited for four days after opening https://github.com/github/gh-actions-lock/pull/135, but there is no response from upstream yet.
Having a version flag helps keep the package healthy, but I think it is not a blocker.
I marked this PR as ready for review. Thank you for the quick review and for waiting these days. :pray:
