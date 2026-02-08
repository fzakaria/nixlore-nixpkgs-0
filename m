From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:15:43 +0000
Message-ID: <487045.rc2779080533@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.aec2b5938a60@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.aec2b5938a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779080533
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -52,6 +33,110 @@ stdenv.mkDerivation {
> [...]
> +    "-DGITHUB_ACTION_BUILD=ON"
> +    "-DDISTRO_NIX=ON"
> +    "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
> +    "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
> +    "-DNIX_ASSETS=${millennium-assets}/share/millennium/assets"
> +    "-DNIX_PYTHON=${millennium-python}"
> +    "-DNIX_PYTHON_LIB=${millennium-python}/lib/libpython${millennium-python.pythonVersion}.so"
> +    "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"

Can we please figure out how to not build a vendored copy of curl here (and all the other dependenciees as well)
