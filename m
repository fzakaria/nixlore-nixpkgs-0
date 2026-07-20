From: "layzyoldman" <layzyoldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Mon, 20 Jul 2026 07:42:28 +0000
Message-ID: <511270.rc3612683541@nixpkgs.nixlore.dev>
In-Reply-To: <511270.rc3608955253@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev> <511270.rc3608955253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270#discussion_r3612683541
X-GitHub-Login: layzyoldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
> @@ -83,14 +99,18 @@ let
> [...]
>          icon = "VESTA";
>          categories = [ "Science" ];
> -        mimeTypes = [ "application/x-vesta" ];
> +        mimeTypes = [
> +          "chemical/x-cif"
> +          "chemical/x-pdb"
> +          "chemical/x-xyz"
> +        ];

Apparently, .vesta is not registered as a MIME type. From [this](https://unix.stackexchange.com/questions/565353/how-to-associate-a-new-custom-mime-type-with-files-based-on-file-extension), we need to write a small XML file, like `mime.xml` for the .vesta type and then associate it in `postInstall` like:

` postInstall = ''
    install -Dm444 ${./mime.xml} $out/share/mime/packages/vesta.xml
  ''`

I took this example from [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/gr/graphest). Seems like a nice quality-of-life addition, but maybe out of the scope of the PR.
