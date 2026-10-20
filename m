From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 13:20:48 +0000
Message-ID: <552820.rc4325413926@nixpkgs.nixlore.dev>
In-Reply-To: <552820.r5585554586@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.r5585554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4325413926
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  profile = ''
> +    export FLUXER_DISABLE_DESKTOP_FILE=1
> +  '';
> +
> +  extraInstallCommands = ''
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

Seems to have been renamed, plus they (now?) hardcode an `/opt/` path that's not relevant/appropriate for nixpkgs:

```suggestion
    install -Dm444 ${appimageContents}/app.fluxer.FluxerDesktopCanary.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/app.fluxer.FluxerDesktopCanary.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
      --replace-fail '"/opt/fluxer-canary/fluxer-canary"' '${pname}'
```
