From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 17:02:12 +0000
Message-ID: <524922.rc3312471112@nixpkgs.nixlore.dev>
In-Reply-To: <524922.patch.d83549d3fd14@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.patch.d83549d3fd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3312471112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -98,6 +98,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # here so the build produces a standard layout.
> +    "-DOV_CPACK_LIBRARYDIR=lib"
> +    "-DOV_CPACK_RUNTIMEDIR=lib"
> +    "-DOV_CPACK_ARCHIVEDIR=lib"
> +    "-DOV_CPACK_INCLUDEDIR=include"
> +    "-DOV_CPACK_OPENVINO_CMAKEDIR=lib/cmake/OpenVINO"
> +    "-DOV_CPACK_PYTHONDIR=python"
> +    "-DOV_CPACK_PLUGINSDIR=lib"

Use `cmakeFeature` where possible.
