From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anker-powerconf-c200-linux-tools: init at 0.1.0
Date: Wed, 19 Aug 2026 11:59:20 +0000
Message-ID: <552728.rc3812731069@nixpkgs.nixlore.dev>
In-Reply-To: <552728.patch.d2f3663a7352@nixpkgs.nixlore.dev>
References: <552728@nixpkgs.nixlore.dev> <552728.patch.d2f3663a7352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552728#discussion_r3812731069
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix b/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p "$out"/bin
> +        cp ./build/anker-powerconf-c200-linux-tools "$out"/bin
> +
> +        runHook postInstall
> +      '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 build/anker-powerconf-c200-linux-tools -t "$out/bin"

    runHook postInstall
  '';
```
