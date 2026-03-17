From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Tue, 17 Mar 2026 18:09:37 +0000
Message-ID: <499992.rc2948658351@nixpkgs.nixlore.dev>
In-Reply-To: <499992.rc2942152715@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.rc2942152715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2948658351
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-audio/default.nix b/pkgs/development/python-modules/anki-audio/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  preBuild =
> +    let
> +      archDir = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
> +    in
> +    ''
> +      mkdir -p mac/${archDir}/dist/audio/Resources
> +      cp ${mpv-unwrapped}/bin/mpv mac/${archDir}/dist/audio/Resources/
> +      cp ${lame}/bin/lame mac/${archDir}/dist/audio/Resources/

i came to the same conclusion regarding `mpv-unwrapped`, thank you for writing it up. 

the change itself is an improvement, thank you.
