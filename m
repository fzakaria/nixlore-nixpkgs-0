From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Mon, 22 Jun 2026 18:31:03 +0000
Message-ID: <528685.rc3454582450@nixpkgs.nixlore.dev>
In-Reply-To: <528685.rc3454136091@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.rc3454136091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3454582450
X-GitHub-Login: mweinelt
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

The features mentioned in the comment are enabled on h.n.o, but they are not default-enabled in nix or lix.
