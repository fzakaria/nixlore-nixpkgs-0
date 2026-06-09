From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: fix ipv6 use
Date: Tue, 09 Jun 2026 09:29:01 +0000
Message-ID: <513871.rc3379490066@nixpkgs.nixlore.dev>
In-Reply-To: <513871.patch.d39f829a290d@nixpkgs.nixlore.dev>
References: <513871@nixpkgs.nixlore.dev> <513871.patch.d39f829a290d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513871#discussion_r3379490066
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gping/package.nix b/pkgs/by-name/gp/gping/package.nix
> @@ -22,6 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-F0QBL7tCCdjnavClqrw8yYxFrY8y4f8h/gcHSpEqBiM=";
>  
> +  patches = [
> +    # Fix use of ipv6 addrs by using ping -6 not ping6
> +    (fetchpatch {
> +      url = "https://github.com/orf/gping/pull/546.patch";

https://github.com/orf/gping/pull/546 is still open, so its `.patch` endpoint isn't a stable fetch target. It could change if the PR is pushed to.

Instead, you can fetch the commit, which is more stable:\*

```suggestion
      # https://github.com/orf/gping/pull/546
      url = "https://github.com/orf/gping/commit/7ef8e1ddec847681c5ef3d4a010a0ad3a7aebab0.patch";
```

\*Although even this could fail if the commit object is garbage collected by GitHub in the future. That's unlikely, though.
