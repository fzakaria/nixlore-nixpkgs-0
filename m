From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flatbuddy: init
Date: Sat, 30 May 2026 08:55:27 +0000
Message-ID: <520605.rc3328483804@nixpkgs.nixlore.dev>
In-Reply-To: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev> <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605#discussion_r3328483804
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 flatbuddy        $out/bin/flatbuddy
> +    install -Dm755 flatbuddy-build   $out/bin/flatbuddy-build
> +    install -Dm755 flatbuddy-exec    $out/bin/flatbuddy-exec
> +    install -Dm755 flatbuddy-inspect $out/bin/flatbuddy-inspect
> +    install -Dm755 flatbuddy-lint    $out/bin/flatbuddy-lint
> +    install -Dm755 flatbuddy-track   $out/bin/flatbuddy-track

```suggestion
    for bin in flatbuddy flatbuddy-build flatbuddy-exec flatbuddy-inspect flatbuddy-lint flatbuddy-track; do
      install -Dm755 $bin $out/bin/$bin
    done
```
