From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Mon, 20 Jul 2026 20:22:14 +0000
Message-ID: <543940.rc3617302101@nixpkgs.nixlore.dev>
In-Reply-To: <543940.patch.f3854ab53621@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev> <543940.patch.f3854ab53621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#discussion_r3617302101
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +        --replace-fail 'await this.getElectronZipPath(downloadOpts)' '"electron.zip"'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/gomuks-desktop
> +    cp -r out/gomuks-desktop-*/* $out/share/gomuks-desktop

The resources directory is enough, the other things are used from the electron that's used in the wrapping process.
Most packages also copy locales and resources.pak, but I have made a PR to stop doing it: #542955

```suggestion
    cp -r out/gomuks-desktop-*/resources $out/share/gomuks-desktop
```
