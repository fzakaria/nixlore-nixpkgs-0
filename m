From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 21:53:18 +0000
Message-ID: <433154.rc2370386031@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356698679@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356698679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370386031
X-GitHub-Login: nikstur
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

> Wait, AFAICT, the activation script still runs when switching into a new generation, it is called by switch-to-generation, and this PR does not offer any replacement for that.

Yes that's a good point. Won't implement the assertion as it would be unnecessarily strict.
