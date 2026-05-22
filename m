From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: 1.0.0 -> 1.1.0, init NixOS module
Date: Fri, 22 May 2026 23:40:51 +0000
Message-ID: <522931.rc3291638946@nixpkgs.nixlore.dev>
In-Reply-To: <522931.patch.7d6b363b7690@nixpkgs.nixlore.dev>
References: <522931@nixpkgs.nixlore.dev> <522931.patch.7d6b363b7690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522931#discussion_r3291638946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
> @@ -39,6 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
>      libadwaita
>    ];
>  
> +  mesonFlags = [ "-Dbuild_daemon=false" ];
> +
> +  postInstall = ''
> +    install -Dm755 ${daemon}/bin/daemon $out/libexec/adw-bluetooth-daemon

```suggestion
    ln -s ${daemon}/bin/daemon $out/libexec/adw-bluetooth-daemon
```
