From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: move to by-name, modernize, adopt
Date: Sun, 12 Oct 2025 11:52:36 +0000
Message-ID: <451165.rc2423731412@nixpkgs.nixlore.dev>
In-Reply-To: <451165.rc2423720165@nixpkgs.nixlore.dev>
References: <451165@nixpkgs.nixlore.dev> <451165.rc2423720165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451165#discussion_r2423731412
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
> @@ -45,7 +44,7 @@ buildPythonApplication rec {
>  
>    postInstall = ''
>      install -Dm644 misc/rare.desktop -t $out/share/applications/
> -    install -Dm644 $out/${python.sitePackages}/rare/resources/images/Rare.png $out/share/pixmaps/rare.png
> +    install -Dm644 $out/${python313.sitePackages}/rare/resources/images/Rare.png $out/share/pixmaps/rare.png

I'm not very familiar with python but using `python` after moving to by-name this happens:
```
install: cannot stat '/nix/store/fs5da2rk3k7y74lj32rmj3py3s4cy7al-rare-1.10.11/lib/python2.7/site-packages/rare/resources/images/Rare.png': No such file or directory
error: Cannot build '/nix/store/k36zkin20k7qdik3jjc718xlacpy0yrj-rare-1.10.11.drv'.
```
