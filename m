From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 09:48:18 +0000
Message-ID: <486143.rc2753463838@nixpkgs.nixlore.dev>
In-Reply-To: <486143.patch.d648f4b35251@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev> <486143.patch.d648f4b35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#discussion_r2753463838
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
> @@ -61,41 +65,54 @@ let
> [...]
> -      command = "mailpit version --no-release-check";
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    version="$($out/bin/mailpit version --no-release-check)"
> +    echo "$version" | grep -q ${version} || (echo -e "ERROR: Couldn't find version ${version} in\n$version"; exit 1)
> +    runHook postInstallCheck
> +  '';

Doing this check as part of the build seems all around better, but left me wondering why we have `testVersion` at all, and then I discovered the docs also mention [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook). Maybe we can use that instead?
