From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Fri, 17 Apr 2026 11:32:09 +0000
Message-ID: <498992.rc3099921840@nixpkgs.nixlore.dev>
In-Reply-To: <498992.rc3040443294@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.rc3040443294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r3099921840
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -65,9 +77,12 @@ python3.pkgs.buildPythonPackage rec {
> [...]
> +    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ themadbit ];
>      mainProgram = "krr";
> +    # slack-sdk tests are broken on aarch64-darwin
> +    # issue: https://github.com/NixOS/nixpkgs/pull/498992#issuecomment-4062632634
> +    broken = stdenv.hostPlatform.system == "aarch64-darwin";

I made a PR to disable the tests on aarch64-darwin, which was merged. This should be ok, now:)
