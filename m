From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 21:32:36 +0000
Message-ID: <433154.rc2356839677@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356698679@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356698679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356839677
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
> @@ -0,0 +1,31 @@
> [...]
> +in
> +{
> +  options.system.nixos-init = {
> +    enable = lib.mkEnableOption ''
> +      nixos-init, a system for bashless initialization.
> +
> +      This doesn't use any `activationScripts`. Anything set in these options is
> +      a no-op here.

Wait, AFAICT, the activation script still runs when switching into a new generation, it is called by `switch-to-generation`, and this PR does not offer any replacement for that. For instance, the etc overlay will not mount the new `/etc` when switching generations without the activation script.
So while the activation script won't run during boot with this change, it's still needed currently.

We can probably move away from having this script, but that will require more changes before we can assert on that option being unset.
