From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: skip breaking tests
Date: Sun, 09 Nov 2025 18:21:59 +0000
Message-ID: <460105.rc2508236548@nixpkgs.nixlore.dev>
In-Reply-To: <460105.patch.a351f03c8603@nixpkgs.nixlore.dev>
References: <460105@nixpkgs.nixlore.dev> <460105.patch.a351f03c8603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460105#discussion_r2508236548
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logrotate/package.nix b/pkgs/by-name/lo/logrotate/package.nix
> @@ -33,8 +33,11 @@ stdenv.mkDerivation rec {
>  
>    preCheck = ''
>      sed -i 's#/bin/date#${lib.getExe' coreutils "date"}#' test/*.sh
> -    # Skip this test because it depends on a working root user, which we don't have in the sandbox
> -    # Exiting with 77 signals that the test is skipped, and we only place it on line 2 because the shebang is on line 1
> +    # Exiting with 77 signals that a test is skipped, and we only place it on line 2 because the shebang is on line 1
> +    # Does not work on certain filesystems due to incorrect sparse file detection.

Link to the upstream issue might be nice?
