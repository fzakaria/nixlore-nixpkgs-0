From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Fri, 17 Apr 2026 12:27:08 +0000
Message-ID: <510385.rc3100243922@nixpkgs.nixlore.dev>
In-Reply-To: <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3100243922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
> @@ -0,0 +1,85 @@
> [...]
> +      internal = true;
> +      type = types.path;
> +    };
> +  };
> +
> +  config = {
> +    driverConfiguration = {
> +      vms = builtins.mapAttrs (name: value: {

I prefer to inherit everything from `lib` to keep simple, consistent and less noisy.
Action not required.
