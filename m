From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muse-sounds-manager: 1.1.0.587 -> 2.0.4.872
Date: Sat, 16 Aug 2025 17:11:27 +0000
Message-ID: <431527.rc2280511615@nixpkgs.nixlore.dev>
In-Reply-To: <431527.patch.42112426d470@nixpkgs.nixlore.dev>
References: <431527@nixpkgs.nixlore.dev> <431527.patch.42112426d470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431527#discussion_r2280511615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -55,24 +57,33 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -p -R res/icons $out/share
>  
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    ln -s ${xdg-utils}/bin/xdg-open $out/bin/open
> +    wrapProgram $out/bin/muse-sounds-manager --prefix PATH : ${unzip}/bin

```suggestion
    wrapProgram $out/bin/muse-sounds-manager \
      --prefix PATH : ${lib.makeBinpath [ unzip ]}
```
