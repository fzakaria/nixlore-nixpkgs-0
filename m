From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 04:47:10 +0000
Message-ID: <453904.rc2609116407@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609116407
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +          args.nativeBuildInputs or [
> +            fetch-deno-deps-scripts
> +          ];
> +        SSL_CERT_FILE = args.SSL_CERT_FILE or "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +        outputHashMode = args.outputHashMode or "recursive";
> +        outputHash = args.outputHash or hash;
> +        outputHashAlgo = args.outputHashAlgo or "sha256";

Please make this: 

1. Uncondtionally use `hash`
2. Unconditoinally pass `""` to `outputHashAlgo`

This forces users to use SRI hashes which is what Nixpkgs wants.
