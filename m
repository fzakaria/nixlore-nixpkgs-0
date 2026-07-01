From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 16:56:30 +0000
Message-ID: <537429.rc3507735873@nixpkgs.nixlore.dev>
In-Reply-To: <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507735873
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -390,8 +390,11 @@ rec {
> [...]
> -    isWasi = {
> -      kernel = kernels.wasi;
> +    isWasi = [
> +      { kernel = kernels.wasip1; }
> +    ];
> +    isWasiP1 = {
> +      kernel = kernels.wasip1;
>      };

It’s probably not going to be common to condition on this specifically? Maybe a case of YAGNI, since you can always just write out the pattern explicitly.
