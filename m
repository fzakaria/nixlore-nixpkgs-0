From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Sun, 14 Jun 2026 08:20:07 +0000
Message-ID: <520433.rc3409241881@nixpkgs.nixlore.dev>
In-Reply-To: <520433.r4492623463@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.r4492623463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3409241881
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
> @@ -100,6 +100,7 @@ let
>        auto-deploy = mkTests ./auto-deploy.nix;
>        configuration = mkTests ./configuration.nix;
>        etcd = mkTests ./etcd.nix;
> +      manifest-cleanup = mkTests ./manifest-cleanup.nix;

Could this be merged with another test (e.g. `configuration`)? For RKE2 especially, tests have a lot of setup time and memory overhead so it's best to have as few as possible.
