From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlauncher: init at 0-unstable-2025-12-30; maintainers: add reylak
Date: Wed, 14 Jan 2026 13:25:35 +0000
Message-ID: <479519.rc2690424682@nixpkgs.nixlore.dev>
In-Reply-To: <479519.patch.a7d7545a0fbf@nixpkgs.nixlore.dev>
References: <479519@nixpkgs.nixlore.dev> <479519.patch.a7d7545a0fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479519#discussion_r2690424682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlauncher/package.nix b/pkgs/by-name/sq/sqlauncher/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  preInstall = ''
> +    cmake -B build -DCMAKE_BUILD_TYPE=Release
> +    cmake --build build -- -j$(nproc)
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sqlauncher $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp sqlauncher $out/bin

    runHook postInstall
  '';
```
