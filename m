From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flow-control: switch to `zig.fetchDeps`, switch update script to `nix-update-script`
Date: Mon, 27 Jul 2026 15:30:48 +0000
Message-ID: <546296.rc3658596860@nixpkgs.nixlore.dev>
In-Reply-To: <546296.patch.4be83f73870b@nixpkgs.nixlore.dev>
References: <546296@nixpkgs.nixlore.dev> <546296.patch.4be83f73870b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546296#discussion_r3658596860
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
> @@ -17,18 +19,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    fetchAll = true;
> +    hash = "sha256-+07sJAnfB+mKziC5j8QfbL/YzjvRLxqRvpuxGKK7/nA=";
>    };
>  
> -  nativeBuildInputs = [ zig_0_15 ];
> +  nativeBuildInputs = [
> +    zig
> +    zig.hook

I think either `zig` or `zig.hook` will do, so you can probably remove one of those.
