From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsign: init at 0.7
Date: Sun, 27 Jul 2025 08:43:37 +0000
Message-ID: <428702.rc2233868326@nixpkgs.nixlore.dev>
In-Reply-To: <428702.rc2233849229@nixpkgs.nixlore.dev>
References: <428702@nixpkgs.nixlore.dev> <428702.rc2233849229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428702#discussion_r2233868326
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin/
> +    cp $TMPDIR/zsign $out/bin/
> +
> +    runHook postInstall
> +  '';

```suggestion
  makeFlags = [
    "CXX=${stdenv.cc.targetPrefix}c++";
    "BINDIR=${placeholder "out"}/bin"
  ];
  preInstall = ''
    mkdir -p $out/bin/
  '';
```
