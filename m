From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 19:03:04 +0000
Message-ID: <501334.rc3029809909@nixpkgs.nixlore.dev>
In-Reply-To: <501334.rc3029601805@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.rc3029601805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029809909
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,11 +107,36 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preFixup = ''
> +  postInstall =
> +    # Move compiler binaries into $dev.
> +    ''
> +      for f in ${builtins.concatStringsSep " " develBins}; do
> +        echo moveToOutput "$f" "$dev"
> +        moveToOutput "$f" "$dev"

This is the preferred way in nixpkgs (see https://nixos.org/manual/nixpkgs/stable/#multiple-output-file-type-groups).
