From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vita3k: init at 3821
Date: Fri, 03 Oct 2025 11:29:16 +0000
Message-ID: <448144.rc2401587707@nixpkgs.nixlore.dev>
In-Reply-To: <448144.patch.9109f5749810@nixpkgs.nixlore.dev>
References: <448144@nixpkgs.nixlore.dev> <448144.patch.9109f5749810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448144#discussion_r2401587707
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  extraPkgs = pkgs: [ pkgs.sdl3 ];
> +  extraInstallCommands = 
> +    let
> +      appimageContents = appimageTools.extract { inherit pname version src; };
> +    in
> +    ''
> +      install -m 444 -D ${appimageContents}/vita3k.desktop -t $out/share/applications

```suggestion
      install -Dm444 ${appimageContents}/vita3k.desktop -t $out/share/applications
```
