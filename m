From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 16 Feb 2026 04:19:06 +0000
Message-ID: <486143.rc2810581176@nixpkgs.nixlore.dev>
In-Reply-To: <486143.rc2753463838@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev> <486143.rc2753463838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#discussion_r2810581176
X-GitHub-Login: phanirithvij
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

I have changed it back to `testVersion`
