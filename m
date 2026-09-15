From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2026.160.6555 -> 2026.239.6882
Date: Tue, 15 Sep 2026 09:47:05 +0000
Message-ID: <557145.rc4014235619@nixpkgs.nixlore.dev>
In-Reply-To: <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
References: <557145@nixpkgs.nixlore.dev> <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557145#discussion_r4014235619
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
> @@ -49,14 +49,16 @@ stdenv.mkDerivation rec {
>      mv usr/sbin/* $out/bin
>      mv usr/lib $out/lib
>      mv usr/share $out/share
> +    # Expose the user-facing `twingate` command (no update-alternatives under Nix).
> +    ln -s twingate-classic $out/bin/twingate
>    '';

```suggestion
installPhase = ''
  runHook preInstall

   mkdir $out
   mv etc $out/
   mv usr/bin $out/bin
   mv usr/sbin/* $out/bin
   mv usr/lib $out/lib
   mv usr/share $out/share
    # Expose the user-facing `twingate` command (no update-alternatives under Nix).
    ln -s twingate-classic $out/bin/twingate
    
    runHook postInstall
 '';
```

i know it's not part of the version bump, but please add these hooks to the installPhase ([docs](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks))
