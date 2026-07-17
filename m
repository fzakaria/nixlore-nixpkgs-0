From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Fri, 17 Jul 2026 22:20:51 +0000
Message-ID: <470797.rc3606524446@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r3606524446
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -103,37 +114,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  configureFlags =
> +    let
> +      inherit (lib) withFeature;
> +    in
> +    [
> +      "--sysconfdir=/etc"
> +      # Audio method falls back from left to right.
> +      "--with-default-audio-method=\"libao,pulse,pipewire,alsa,oss\""

```suggestion
    ''--with-default-audio-method="${
      lib.concatStringsSep "," (
        lib.optional withLibao "libao"
        ++ lib.optional withPulse "pulse"
        ++ lib.optional withAlsa "alsa"
        ++ lib.optional withPipewire "pipewire"
        ++ lib.optional withOss "oss"
      )
    }"''
```
Having a hard coded string of audio output methods means that speechd could use a method, even if it is not enabled.
