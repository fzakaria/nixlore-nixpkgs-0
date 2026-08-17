From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffcut: init at 2.0
Date: Mon, 17 Aug 2026 17:07:50 +0000
Message-ID: <553568.rc3797429276@nixpkgs.nixlore.dev>
In-Reply-To: <553568.patch.a960a16ac049@nixpkgs.nixlore.dev>
References: <553568@nixpkgs.nixlore.dev> <553568.patch.a960a16ac049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553568#discussion_r3797429276
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffcut/package.nix b/pkgs/by-name/ff/ffcut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  unpackPhase = ''
> +    sourceRoot=.
> +    cp $src $sourceRoot/ffcut
> +  '';
> +
> +  installPhase = ''
> +    install -D $sourceRoot/ffcut $out/bin/ffcut
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D $sourceRoot/ffcut $out/bin/ffcut
    runHook postInstall
  '';
```
It never hurts to add these, but it might help in the future.
