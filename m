From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 17:02:01 +0000
Message-ID: <480103.rc2699284510@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698710523@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698710523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2699284510
X-GitHub-Login: kulczwoj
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

Ah, ok. It's fine by me not to have package variants in `passthru`; I added them, because this was what I ad hoc came up with as a way to provide variant without self-updates in my first response that you liked :), so in case you preferred passthru I added it :)

So to keep things simple I'll remove it.
