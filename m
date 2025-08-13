From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:57:53 +0000
Message-ID: <433247.rc2272007680@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272007680
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +    separateDebugInfo = true;
> +    # vtk uses qtbase so we're forced to specify wrapping behavior
> +    dontWrapQtApps = true;
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp ./*.so $out/

```suggestion
      runHook preInstall

      mkdir $out
      cp ./*.so $out/

      runHook postInstall
```
