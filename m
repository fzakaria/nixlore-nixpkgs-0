From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Thu, 07 Aug 2025 16:20:57 +0000
Message-ID: <429417.rc2260821810@nixpkgs.nixlore.dev>
In-Reply-To: <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2260821810
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    let
> +      contents = appimageTools.extract { inherit pname version src; };
> +    in
> +    ''
> +      install -m 444 -D ${contents}/deezer-desktop.desktop -t $out/share/applications
> +
> +      substituteInPlace $out/share/applications/deezer-desktop.desktop \
> +        --replace "Exec=AppRun" "Exec=${pname}"

```suggestion
        --replace-fail "Exec=AppRun" "Exec=${pname}"
```
see the warning when building
