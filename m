From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 09:25:04 +0000
Message-ID: <532236.rc3419551749@nixpkgs.nixlore.dev>
In-Reply-To: <532236.patch.dcd770c0adf3@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.patch.dcd770c0adf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3419551749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
> @@ -68,19 +68,19 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> [...]
> -          'flatc_path = "${lib.getExe pkgs.flatbuffers}"'
> -    ''
> +    # ''
> +    #   substituteInPlace exir/_serialize/_flatbuffer.py \
> +    #     --replace-fail \
> +    #       'flatc_path = "flatc"' \
> +    #       'flatc_path = "${lib.getExe pkgs.flatbuffers}"'
> +    # ''

Won't this be required at run time? If so, we need to leave this patch.
