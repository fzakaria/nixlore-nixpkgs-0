From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Sun, 26 Apr 2026 10:31:24 +0000
Message-ID: <508733.rc3143343398@nixpkgs.nixlore.dev>
In-Reply-To: <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3143343398
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      hyprcap
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 hyprcap $out/bin/hyprcap
> +    wrapProgram $out/bin/hyprcap --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    install -m755 hyprcap $out/bin/hyprcap
    wrapProgram $out/bin/hyprcap --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
    
    runHook postInstall
  '';
```
