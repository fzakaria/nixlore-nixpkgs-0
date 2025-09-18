From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytsurf: init at 3.1.8
Date: Thu, 18 Sep 2025 14:34:42 +0000
Message-ID: <443934.rc2359635891@nixpkgs.nixlore.dev>
In-Reply-To: <443934.patch.d0a438b96ab8@nixpkgs.nixlore.dev>
References: <443934@nixpkgs.nixlore.dev> <443934.patch.d0a438b96ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443934#discussion_r2359635891
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytsurf/package.nix b/pkgs/by-name/yt/ytsurf/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D ytsurf.sh $out/bin/${finalAttrs.meta.mainProgram}
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}

Hardcode names.
```suggestion
    install -D ytsurf.sh $out/bin/ytsurf
    wrapProgram $out/bin/ytsurf \
      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
```
