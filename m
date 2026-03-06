From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: expose makeMuslParsedPlatform
Date: Fri, 06 Mar 2026 22:32:43 +0000
Message-ID: <490520.rc2898183853@nixpkgs.nixlore.dev>
In-Reply-To: <490520.patch.4cd3967a6840@nixpkgs.nixlore.dev>
References: <490520@nixpkgs.nixlore.dev> <490520.patch.4cd3967a6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490520#discussion_r2898183853
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -974,6 +974,41 @@ rec {
>      in
>      "${cpuName}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
>  
> +  # This is a function from parsed platforms (like stdenv.hostPlatform.parsed)
> +  # to parsed platforms.
> +  makeMuslParsedPlatform =

```suggestion
  mkMuslSystem =
```

what stdenv calls a "parsed platform" is what lib/systems calls a "system". also, everything in lib/systems is using the `mk*` shorthand, this is the only one to use `make*`. since the motivation for moving this here is to make it part of the public API, we should aim for consistency with the rest of that API.
