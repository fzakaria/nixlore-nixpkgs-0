From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flow-control: switch to `zig.fetchDeps`, switch update script to `nix-update-script`
Date: Mon, 27 Jul 2026 15:29:36 +0000
Message-ID: <546296.rc3658586658@nixpkgs.nixlore.dev>
In-Reply-To: <546296.patch.4be83f73870b@nixpkgs.nixlore.dev>
References: <546296@nixpkgs.nixlore.dev> <546296.patch.4be83f73870b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546296#discussion_r3658586658
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
> @@ -3,9 +3,11 @@
> [...]
>  }:
> -
> +let
> +  zig = zig_0_15;
> +in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "flow-control";
>    version = "0.7.2";

While you are at it you could probably add these too, if you want.

```suggestion
  version = "0.7.2";
  __structuredAttrs = true;
  strictDeps = true;
```
