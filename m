From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deckboard: init at 3.1.4
Date: Fri, 09 Jan 2026 22:49:36 +0000
Message-ID: <478413.rc2677835204@nixpkgs.nixlore.dev>
In-Reply-To: <478413.patch.9c1e913c7fcb@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev> <478413.patch.9c1e913c7fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413#discussion_r2677835204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deckboard/package.nix b/pkgs/by-name/de/deckboard/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

```suggestion
    install -m 444 -D ${appimageContents}/deckboard.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/deckboard.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=deckboard'
```
