From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 04:46:08 +0000
Message-ID: <453904.rc2609114787@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609114787
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +        denoLock,
> +        pname,
> +        version,
> +        ...
> +      }@args:
> +      {
> +        name = args.name or "denoDeps-transformedDenoLock-${finalAttrs.pname}-${finalAttrs.version}";
> +        src = args.src or null;

This is a bit of a weird thing to write as it make `src` conditional, but the buildPhase never uses src. I personally would unconditonally make `src = denoLock`, then it should just do a `cat` unpack.
