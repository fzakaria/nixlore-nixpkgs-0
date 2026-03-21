From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, pybind11-protobuf: fix build with protobuf 34
Date: Sat, 21 Mar 2026 09:25:43 +0000
Message-ID: <501639.rc2969373371@nixpkgs.nixlore.dev>
In-Reply-To: <501639.rc2967409799@nixpkgs.nixlore.dev>
References: <501639@nixpkgs.nixlore.dev> <501639.rc2967409799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501639#discussion_r2969373371
X-GitHub-Login: gonsolo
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

I split into two commits. I'm not exactly sure this is related, I just did a "nix flake update", things fell apart, and I'm trying to fix things. Obviously some other party did an upgrade on whatever package without running a thorough nix review. Also the pybind11_protobuf situation is sad because there are no releases, an old main branch, and some CI branches fixing thing from some private repo.
