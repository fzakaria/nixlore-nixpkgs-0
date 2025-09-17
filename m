From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 20:29:39 +0000
Message-ID: <433154.rc2356698679@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356698679
X-GitHub-Login: GrimmTheShrimp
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

Should this be formalized in an eval warning checking whether init scripts are empty? As it stands, this might not be super discoverable.

Something something:
```nix
warnings = [
  (lib.mkIf (config.system.activationScripts != {}) "...")
];
```

Not sure, this might be overly noisy, but aiui the move is away from activation scripts anyways (instead using systemd services and nixos-init), so warning in the case where they don't work *at all* might be appropriate.
