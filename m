From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Tue, 09 Dec 2025 21:42:27 +0000
Message-ID: <453904.rc2604471476@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2604471476
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +            name: _: builtins.any (otherName: name == otherName) argNamesForFodInvalidation
> +          ) mergedArgs;
> +
> +          mergedArgs = defaultArgs // args;
> +
> +          pname = args.pname or "";
> +          version = args.version or "";
> +          name = args.name or "denoDeps-fetched-${pname}-${version}";

```suggestion
          name = args.name or "denoDeps-fetched-${finalAttrs.pname}-${finalAttrs.version}";
```
