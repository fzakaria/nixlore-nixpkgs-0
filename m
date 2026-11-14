From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empserver: disable tests on aarch64-linux
Date: Sat, 14 Nov 2026 13:13:48 +0000
Message-ID: <588160.rc4573622668@nixpkgs.nixlore.dev>
In-Reply-To: <588160.patch.840d2893aee6@nixpkgs.nixlore.dev>
References: <588160@nixpkgs.nixlore.dev> <588160.patch.840d2893aee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588160#discussion_r4573622668
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -55,7 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ./bootstrap
>    '';
>  
> -  doCheck = true;
> +  # The smoke-test fails on aarch64-linux (journal.log mismatch);
> +  # disable the check phase there until it is fixed upstream.
> +  doCheck = stdenv.hostPlatform.system != "aarch64-linux";

supernit: there's also `pkgs.stdenv.hostPlatform.isx86_64`
