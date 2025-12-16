From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Tue, 16 Dec 2025 13:49:01 +0000
Message-ID: <470887.rc2623358367@nixpkgs.nixlore.dev>
In-Reply-To: <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2623358367
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    meson install -C build
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  dontWrapGApps = true;
  
  preFixup = ''
    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
  '';

```
