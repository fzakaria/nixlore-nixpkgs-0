From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Wed, 06 May 2026 01:27:48 +0000
Message-ID: <512623.rc3192483634@nixpkgs.nixlore.dev>
In-Reply-To: <512623.patch.eaf3faa714e5@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev> <512623.patch.eaf3faa714e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#discussion_r3192483634
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
> @@ -43,14 +43,19 @@ let
> [...]
>      if depsHash != null then
>        depsHash
>      else
>        {
> -        x86_64-linux = "sha256-dQpkB4jRfJOB14AO5ynoL3VObI1af7nTI3vbMr5N6/g=";
> -        aarch64-linux = "sha256-59sY+bpGsKMDthcj+jw00WhN+vsP5MOTXy0m8HJxebM=";
> +        x86_64-linux = "sha256-+oEQV3VfZu+p/f6Sif9pj2AkaA9+u0M8k+czdlcDLXI=";
> +        aarch64-linux = "HELP-FIXME";

Can confirm that this fixes the build on `x86_64-linux`. Also, here's the `aarch64-linux` hash y'all have been looking for:

```suggestion
        aarch64-linux = "sha256-FcZfRinOd5KO6VnO9cx6ZQxJJ+KCFfB3Nk2k7zMuVU4=";
```

ZHF: #516381
