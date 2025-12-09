From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Tue, 09 Dec 2025 21:37:10 +0000
Message-ID: <453904.rc2604457136@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2604457136
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +        let
> +          pname = args.pname or "";
> +          version = args.version or "";
> +        in
> +        {
> +          name = "denoDeps-transformedDenoLock-${pname}-${version}";
> +          src = null;
> +          unpackPhase = "true";

1. The arguments to the build helper should be in the function passed to `extendDrvArgs`. You can see an example [here](https://github.com/RossSmyth/press/blob/main/src/buildTypstDocument.nix)
2. Since this is a new interface, I would require `pname`, and `version`.
3. Rather than setting `unpackPhase` to `true`, just disable it.
4. Access other attribute via `finalAttrs` so that the fixed-point overrides propogate properly
```suggestion
    lib.extendMkDerivation {
      constructDrv = stdenvNoCC.mkDerivation;
      extendDrvArgs =
        finalAttrs: {
          pname ? "",
          version ? "",
          ...
        }@args:
        {
          name = "denoDeps-transformedDenoLock-${finalAttrs.pname}-${finalAttrs.version}";
          src = null;
          dontUnpack = true;
```
