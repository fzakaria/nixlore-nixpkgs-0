From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Tue, 24 Mar 2026 00:45:29 +0000
Message-ID: <502666.rc2978394616@nixpkgs.nixlore.dev>
In-Reply-To: <502666.rc2978238955@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.rc2978238955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978394616
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
> @@ -117,14 +114,19 @@ stdenv.mkDerivation rec {
> [...]
>          mkdir -p $out/bin
>          ln -s $programPath $binaryPath
>      done
>  
> +    # create cached byte-code at build time, see https://docs.python.org/3/library/compileall.html
> +    # some vendored third-party code won't compile because it's still python 2, so compileall will
> +    # report an error, skip the file, and eventually exit 1, but we can safely ignore these.
> +    ${pythonEnv}/bin/python -m compileall $out/google-cloud-sdk || true

Done.
