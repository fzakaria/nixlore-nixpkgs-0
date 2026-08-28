From: "chgrv" <chgrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ab-av1: Fix ffmpeg missing from PATH, add maintainer
Date: Fri, 28 Aug 2026 12:10:23 +0000
Message-ID: <553581.rc3880457060@nixpkgs.nixlore.dev>
In-Reply-To: <553581.rc3876780982@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev> <553581.rc3876780982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581#discussion_r3880457060
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
> @@ -19,9 +21,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    makeWrapper
> +  ];
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    wrapProgram $out/bin/ab-av1 \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          (ffmpeg.override {

Done. Also tested manually after switching, still works as it should
