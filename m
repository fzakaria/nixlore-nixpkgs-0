From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Mon, 18 May 2026 15:54:38 +0000
Message-ID: <521432.rc3260273327@nixpkgs.nixlore.dev>
In-Reply-To: <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev> <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3260273327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -156,6 +178,7 @@ python3Packages.buildPythonApplication rec {
>      install -Dm755 extra/tauonmb.desktop $out/share/applications/tauonmb.desktop
>      mkdir -p $out/share/icons/hicolor/scalable/apps
>      install -Dm644 extra/tauonmb{,-symbolic}.svg $out/share/icons/hicolor/scalable/apps
> +    ln -s ${lib.meta.getExe lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver

```suggestion
    ln -s ${lib.getExe lrclib-solver} $out/${python3Packages.python.sitePackages}/tauon/lrclib-solver
```
