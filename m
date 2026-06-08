From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 11:50:29 +0000
Message-ID: <527698.rc3372948831@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.b2be0d99ea0f@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.b2be0d99ea0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3372948831
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/libexec
> +    cp $src/index.mjs $out/libexec
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/mail-tlsa-check-exporter \
> +      --append-flag $out/libexec/index.mjs
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/libexec
    cp $src/index.mjs $out/libexec

    makeWrapper ${lib.getExe nodejs} $out/bin/mail-tlsa-check-exporter \
      --append-flag $out/libexec/index.mjs

    runHook postInstall
  '';
```

When overriding a phase, always call the pre and post hooks.
