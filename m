From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 20 Jun 2026 05:25:13 +0000
Message-ID: <444673.rc3445518266@nixpkgs.nixlore.dev>
In-Reply-To: <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3445518266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -1,50 +1,52 @@
> [...]
>  
> -  build-system = [
> -    python3Packages.poetry-core
> +  makeCacheWritable = true;
> +  npmRoot = "fittrackee_client";
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;

```suggestion
    inherit (finalAttrs) pname version src;
```
