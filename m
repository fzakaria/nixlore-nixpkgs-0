From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 13:45:15 +0000
Message-ID: <475731.rc2656369038@nixpkgs.nixlore.dev>
In-Reply-To: <475731.rc2656073547@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev> <475731.rc2656073547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#discussion_r2656369038
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,6 +56,10 @@ buildPythonPackage rec {
>      urllib3
>    ];
>  
> +  pythonRelaxDeps = [
> +    "cryptoparser"

According to the aforementioned documentation section:

> However, this commonly causes issues when packaging in Nixpkgs, because the dependencies that this package may need are too new or old for the package to build correctly.

So it seems that relaxing dependencies that are too new is valid as well.

> Plus, we can update the packages and actually satisfy the original requirements instead of just unpin it and call it good.

In simple cases, sure, but we may not always be able to do so, especially if we need multiple versions. But it seems to be good either way, in this case.

> What if the package actually require a feature from the newer version? This could break it.

You're right, and that's why unit tests are important in making sure that doesn't happen. And although we can't really tell for this particular package since they're turned off, the [dependency bump](https://gitlab.com/coroner/cryptoparser/-/compare/v1.0.1...v1.0.2?from_project_id=11596572) doesn't seem to be breaking.

In conclusion, I think this boils down to our better judgement in what should be pinned, updated or relaxed.
