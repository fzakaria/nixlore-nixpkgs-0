From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol_light: fix broken bash interpreter
Date: Sun, 28 Dec 2025 16:05:40 +0000
Message-ID: <474464.rc2649786252@nixpkgs.nixlore.dev>
In-Reply-To: <474464.rc2649446955@nixpkgs.nixlore.dev>
References: <474464@nixpkgs.nixlore.dev> <474464.rc2649446955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474464#discussion_r2649786252
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/hol_light/default.nix b/pkgs/applications/science/logic/hol_light/default.nix
> @@ -52,6 +53,11 @@ stdenv.mkDerivation {
>  
>    patches = [ ./0004-Fix-compilation-with-camlp5-7.11.patch ];
>  
> +  postPatch = ''
> +    substituteInPlace hol_4.sh hol_4.14.sh holtest holtest_parallel \
> +      --replace-fail "/bin/bash" "${bash}/bin/bash"
> +  '';
> +

This accomplishes the exact same result in a much cleaner way. Thank you, @Aleksanaa!
