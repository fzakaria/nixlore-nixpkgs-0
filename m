From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completor: init at 0.2.0
Date: Mon, 12 Oct 2026 00:17:44 +0000
Message-ID: <568244.rc4243836363@nixpkgs.nixlore.dev>
In-Reply-To: <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
References: <568244@nixpkgs.nixlore.dev> <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568244#discussion_r4243836363
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-completor/package.nix b/pkgs/by-name/ba/bash-completor/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 755 dist/bash-completor -t $out/bin

The program is not hermetic:

```
>  PATH= ./result/bin/bash-completor --help
./result/bin/bash-completor: line 671: cat: command not found
```

You need to add coreutils and gnused.
