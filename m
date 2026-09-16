From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 07:29:20 +0000
Message-ID: <558711.rc4023528660@nixpkgs.nixlore.dev>
In-Reply-To: <558711.rc4023003334@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.rc4023003334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4023528660
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  inherit (versionData)
> +    version
> +    hash
> +    vendorHash
> +    pnpmDepsHash
> +    ;
> +in
> +buildGo127Module (finalAttrs: {

`buildGoModule` currently points to `go_1_26` in nixpkgs, while upstream requires `go 1.27.0`:
https://github.com/Wei-Shaw/sub2api/blob/main/backend/go.mod#L3

With `GOTOOLCHAIN=local` an older toolchain refuses to build it, so `buildGo127Module` is required for now. Happy to switch back to `buildGoModule` once the default toolchain is bumped to 1.27.
