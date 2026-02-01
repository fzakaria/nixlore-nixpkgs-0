From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qidi-studio: init at 2.04.01.11
Date: Sun, 01 Feb 2026 23:58:37 +0000
Message-ID: <481347.rc2752142990@nixpkgs.nixlore.dev>
In-Reply-To: <481347@nixpkgs.nixlore.dev>
References: <481347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481347#discussion_r2752142990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-studio-bin/package.nix b/pkgs/by-name/qi/qidi-studio-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/QIDIStudio.desktop $out/share/applications/QIDIStudio.desktop
> +    install -m 444 -D ${appimageContents}/QIDIStudio.png \
> +      $out/share/icons/hicolor/scalable/apps/QIDIStudio.png
> +    substituteInPlace $out/share/applications/QIDIStudio.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    wrapProgram "$out/bin/${pname}" \

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=qidi-studio'
    wrapProgram "$out/bin/qidi-studio" \
```
