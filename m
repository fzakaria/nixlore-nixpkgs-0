From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: do not remove CLI for Darwin
Date: Tue, 16 Dec 2025 01:09:26 +0000
Message-ID: <471126.rc2621350407@nixpkgs.nixlore.dev>
In-Reply-To: <471126.rc2621314529@nixpkgs.nixlore.dev>
References: <471126@nixpkgs.nixlore.dev> <471126.rc2621314529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471126#discussion_r2621350407
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
> @@ -168,7 +168,10 @@ stdenv.mkDerivation rec {
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir $out/Applications
>      mv $out/bin/*.app $out/Applications
> -    rmdir $out/bin || true
> +    ln \
> +      -s \
> +      "$out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD" \
> +      "$out/bin/openscad"

Addressed with amend commit.
