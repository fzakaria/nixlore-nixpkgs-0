From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Tue, 25 Aug 2026 23:13:05 +0000
Message-ID: <552387.rc3858279274@nixpkgs.nixlore.dev>
In-Reply-To: <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r3858279274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,87 +43,91 @@ let
> [...]
> -      --prefix PATH : ${ffmpeg}/bin \
> +      --prefix PATH : ${lib.strings.makeBinPath [ ffmpeg ]} \
>        --add-flags "backend.app.main:app"
>  
>      runHook postInstall
>    '';
>  
> +  passthru = {

This should probably not be in passthru and be in a let in at the top of the package.
