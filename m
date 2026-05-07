From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 15:49:30 +0000
Message-ID: <514876.rc3202799122@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202799122
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  checkTarget = "checkdirs";
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv bin $out/bin

```suggestion    
    runHook preInstall
    install -Dm755 bin/cohomcalg $out/bin/cohomcalg
    runHook postInstall
```
Custom phases must include `runHook pre<...>` and `runHook post<...>`.
