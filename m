From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:47:57 +0000
Message-ID: <506686.rc3724305500@nixpkgs.nixlore.dev>
In-Reply-To: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev> <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#discussion_r3724305500
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/share/lib/"
> +    cp -Pr --no-preserve=ownership packages/desktop-electron/dist/*-unpacked/ "$out/share/lib/actual/"

So we can save a lot of space by only copying the application build when we use the nixpkgs electron anyway:

```suggestion
    mkdir -p "$out/share/lib/actual"
    # The shared electron package will be used so only install the application resources produced by electron-builder
    mkdir "$out/share/lib/actual/resources"
    cp -Pr --no-preserve=ownership \
      packages/desktop-electron/dist/*-unpacked/resources/{app.asar,app.asar.unpacked,extra-resources} \
      "$out/share/lib/actual/resources/"
```

I tested this locally and it worked fine, but I would recommend you to double check.
