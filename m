From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkKops: use lib.extendMkDerivation
Date: Thu, 12 Feb 2026 20:47:00 +0000
Message-ID: <489533.rc2800989443@nixpkgs.nixlore.dev>
In-Reply-To: <489533.patch.b3168b3fe0f4@nixpkgs.nixlore.dev>
References: <489533@nixpkgs.nixlore.dev> <489533.patch.b3168b3fe0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489533#discussion_r2800989443
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/mkkops.nix b/pkgs/applications/networking/cluster/kops/mkkops.nix
> @@ -0,0 +1,70 @@
> [...]
> +      version,
> +      sha256,
> +      rev ? version,
> +      ...
> +    }:
> +    {
> +      pname = "kops";
> +      inherit version;

Don't need to inherit unless you set a default attr value with `extendMkDerivation`, it merges the attrs by default. 
```suggestion
```
