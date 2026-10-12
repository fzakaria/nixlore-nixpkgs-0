From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode_2: init at 2.0.26
Date: Mon, 12 Oct 2026 13:20:09 +0000
Message-ID: <572946.rc4248473244@nixpkgs.nixlore.dev>
In-Reply-To: <572946.patch.bbc0d42f33ff@nixpkgs.nixlore.dev>
References: <572946@nixpkgs.nixlore.dev> <572946.patch.bbc0d42f33ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572946#discussion_r4248473244
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode_2/package.nix b/pkgs/by-name/op/opencode_2/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.sigtool
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cp -R ${finalAttrs.passthru.node_modules}/. .

If you're gonna use a drv-attr in the buildscript, why make it a passthru?

`passthru` _mostly_ exists to avoid rebuilds, which doesn't apply when the value is interpolated into the buildscript. By avoiding passthru, we can benefit from normal drv-attr behaviour, including the value being available as a shell variable, e.g.:
```suggestion
    cp -R "$node_modules"/. .
```
