From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:39:18 +0000
Message-ID: <480103.rc2698764141@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698710523@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698710523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698764141
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +    export LD_LIBRARY_PATH=${libtensorflow-gpu}/lib
> +    export XLA_FLAGS=--xla_gpu_cuda_data_dir=${cudaPackages.cudatoolkit}
> +  '';
> +
> +  runScript = "/opt/${appname}/bin/${appname}.sh";
> +
> +  # Override final package `pixinsight`, while preventing recursion in `passthru`
> +  overridePkg =

More general; why would you passthru the other variants at all? :) For me it would be fine to just access them by overriding the arguments for cuda and updates.
