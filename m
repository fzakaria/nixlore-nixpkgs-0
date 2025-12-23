From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Tue, 23 Dec 2025 01:36:51 +0000
Message-ID: <472353.rc2641676942@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637452117@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637452117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2641676942
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/default.nix b/nixos/modules/services/networking/bore/server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config =
> +    let
> +      enabledServices = lib.filterAttrs (_: v: v.enable) cfg.servers;
> +    in
> +    {
> +      systemd.services = lib.mapAttrs' (name: value: {

Yeah, I agree the latter reads a lot easier. I've changed it to be a mix of the two. `mkBoreService` now takes a `kind`, which is either `"server"` or `"local"`. This is used to string interpolate into the service name (and part of the `script`). The function also creates a let binding for `isServer`, which is simply equal to `(kind == "server")`. This variable is then used just as before, letting me do conditional definitions of `script` and `environment`.

P.S. My apologizes for the 1 day delay. I was quite busy yesterday with other work. And this goes without saying, but thank you so much for taking the time to review this PR. It's been quite the learning experience for me and I truly appreciate it!
