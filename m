From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: fix ipv6 use
Date: Tue, 09 Jun 2026 09:24:25 +0000
Message-ID: <513871.rc3379457512@nixpkgs.nixlore.dev>
In-Reply-To: <513871.patch.d39f829a290d@nixpkgs.nixlore.dev>
References: <513871@nixpkgs.nixlore.dev> <513871.patch.d39f829a290d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513871#discussion_r3379457512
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

Personally, I like to add a `name` to fetched patches. Often, this makes them self-documenting enough to avoid needing a comment (not always). It also makes build outputs and store objects more descriptive.


```suggestion
    (fetchpatch {
      name = "fix-ipv6-addrs-by-using-new-flag.patch";
```

(This isn't blocking feedback, just a suggestion)
