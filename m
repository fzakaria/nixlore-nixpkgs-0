From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Mon, 22 Jun 2026 17:17:15 +0000
Message-ID: <528685.rc3454136091@nixpkgs.nixlore.dev>
In-Reply-To: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3454136091
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-writable-store.nix b/nixos/tests/nixos-test-driver/nspawn-writable-store.nix
> @@ -0,0 +1,41 @@
> [...]
> +{
> +  name = "nspawn-writable-store";
> +
> +  meta.maintainers = with lib.maintainers; [ kiara ];
> +  # nspawn containers rely upon sandbox features (auto-allocate-uids,
> +  # cgroups, uid-range) that are currently unavailable in hydra, matching
> +  # `containers.nix`.
> +  meta.hydraPlatforms = [ ];

I thought nspawn container tests can be run now as long as they don't need `/dev/net`? @mweinelt
