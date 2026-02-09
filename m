From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: use lib.extendMkDerivation
Date: Mon, 09 Feb 2026 20:28:44 +0000
Message-ID: <487780.rc2784374034@nixpkgs.nixlore.dev>
In-Reply-To: <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
References: <487780@nixpkgs.nixlore.dev> <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487780#discussion_r2784374034
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -907,67 +907,83 @@ rec {
> [...]
> +            ''
> +              Unfortunately, we cannot download file ${name_} automatically.
> +              Please go to ${url} to download it yourself, and add it to the Nix store
> +              using either
> +                nix-store --add-fixed ${hashAlgo} ${name_}
> +              or
> +                nix-prefetch-url --type ${hashAlgo} file:///path/to/${name_}
> +            '';

Use the proper name once overriden
```suggestion
              Unfortunately, we cannot download file ${finalAttrs.name} automatically.
              Please go to ${url} to download it yourself, and add it to the Nix store
              using either
                nix-store --add-fixed ${hashAlgo} ${finalAttrs.name}
              or
                nix-prefetch-url --type ${hashAlgo} file:///path/to/${finalAttrs.name}
            '';
```
