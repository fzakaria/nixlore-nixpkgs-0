From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Tue, 02 Dec 2025 23:38:24 +0000
Message-ID: <467290.rc2583131074@nixpkgs.nixlore.dev>
In-Reply-To: <467290.patch.600857569ede@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev> <467290.patch.600857569ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290#discussion_r2583131074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "postInstallPhase"
> +    "fixupPhase"
> +  ];
> +
> +  installPhase = lib.optionalString enableNiri ''
> +    install -Dm0644 $src/niri/cosmic-ext-niri.desktop $out/share/wayland-sessions/cosmic-ext-niri.desktop
> +    install -Dm0755 $src/niri/start-cosmic-ext-niri $out/bin/start-cosmic-ext-niri
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  '' +lib.optionalString enableNiri ''
    install -Dm0644 $src/niri/cosmic-ext-niri.desktop $out/share/wayland-sessions/cosmic-ext-niri.desktop
    install -Dm0755 $src/niri/start-cosmic-ext-niri $out/bin/start-cosmic-ext-niri
  '' + ''
    runHook postInstall
  '';
```
