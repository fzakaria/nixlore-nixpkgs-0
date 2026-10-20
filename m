From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Tue, 20 Oct 2026 06:49:55 +0000
Message-ID: <574874.rc4322217403@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4319313840@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4319313840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4322217403
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -162,6 +168,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Pass OAuth callback URLs and opened files to the application.
> +    substituteInPlace "$out/share/applications/readest.desktop" \
> +      --replace-fail $'Exec=readest\n' $'Exec=readest %U\n'

If that PR will fix this, could you please link it in the comment?
