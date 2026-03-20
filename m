From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, pybind11-protobuf: fix build with protobuf 34
Date: Fri, 20 Mar 2026 18:44:03 +0000
Message-ID: <501639.rc2967409799@nixpkgs.nixlore.dev>
In-Reply-To: <501639.patch.f7e12b105def@nixpkgs.nixlore.dev>
References: <501639@nixpkgs.nixlore.dev> <501639.patch.f7e12b105def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501639#discussion_r2967409799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -206,6 +206,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest --output-on-failure -E "python_math_opt_.*"
> +    runHook postCheck
> +  '';
> +

How is this related? Can you consider moving it to its own commit please?
