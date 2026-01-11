From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Sun, 11 Jan 2026 23:54:11 +0000
Message-ID: <450587.rc2680547779@nixpkgs.nixlore.dev>
In-Reply-To: <450587.rc2680535593@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.rc2680535593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2680547779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -262,21 +278,29 @@ effectiveStdenv.mkDerivation rec {
> [...]
> -  };
> +  env =
> +    lib.optionalAttrs effectiveStdenv.cc.isClang {
> +      NIX_CFLAGS_COMPILE = "-Wno-error";
> +    }
> +    // lib.optionalAttrs effectiveStdenv.cc.isGNU {
> +      # error: loop variable 'provider' creates a copy from type 'const gsl::not_null<const onnxruntime::IExecutionProvider*>' [-Werror=range-loop-construct]
> +      NIX_CFLAGS_COMPILE = "-Wno-error=range-loop-construct";

Indeed. Done!
