From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamr: init at 1.1
Date: Fri, 14 Aug 2026 20:37:07 +0000
Message-ID: <552580.rc3787012508@nixpkgs.nixlore.dev>
In-Reply-To: <552580.r4941012077@nixpkgs.nixlore.dev>
References: <552580@nixpkgs.nixlore.dev> <552580.r4941012077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552580#discussion_r3787012508
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamr/package.nix b/pkgs/by-name/ha/hamr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  runtimeInputs = [ nodejs ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib
> +    cp alphabets.js compress.js standalone.js $out/lib
> +    makeWrapper ${lib.getExe nodejs} $out/bin/hamr \
> +      --add-flags "$out/lib/standalone.js"

```suggestion
      --add-flags "$out/lib/standalone.js"
    runHook postInstall
```
