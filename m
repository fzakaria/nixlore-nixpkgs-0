From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace deprecated obs-studio-plugins.obs-vertical-canvas and obs-studio-plugins.obs-aitum-multistream with aitum-stream-suite
Date: Sun, 15 Feb 2026 12:20:46 +0000
Message-ID: <483468.c3904352320@nixpkgs.nixlore.dev>
In-Reply-To: <483468@nixpkgs.nixlore.dev>
References: <483468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483468#issuecomment-3904352320
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@ToRRent1812](https://github.com/ToRRent1812) I've made my own package that can be found here: https://github.com/AxiteYT/nix-config/blob/main/pkgs/obs-aitum-stream-suite/default.nix
> 
> Whilst it _works_ I found that I had to start launching OBS with xwayland otherwise I would crash completely (see example below), I believe from memory it was QT related and I can see that the developers have made a [commit](https://github.com/Aitum/obs-aitum-stream-suite/commit/b971fb77e2511e2e87d08d721bbfd9a6648ee132) related to QT fixes (Seems to be more on the compilation side)
> 
>   programs.obs-studio = {
>     enable = true;
>     package = pkgs.symlinkJoin {
>       name = "obs-studio-xwayland";
>       paths = [ pkgs.obs-studio ];
>       nativeBuildInputs = [ pkgs.makeWrapper ];
>       postBuild = ''
>         wrapProgram $out/bin/obs --set QT_QPA_PLATFORM xcb
>       '';
>     };

It relies on CEF so wayland isn't a thing yet. If You use obs in wayland session, You run it with xcb platform anyway.
