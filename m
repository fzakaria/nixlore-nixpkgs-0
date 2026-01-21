From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Wed, 21 Jan 2026 06:28:00 +0000
Message-ID: <480738.rc2711148458@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704106674@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704106674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2711148458
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
> @@ -1,55 +1,83 @@
> [...]
> +  # distributed configuration stores
> +  enableConsul ? true,
> +  enableEtcd ? true,
> +  enableEtcd3 ? true,
> +  enableExhibitor ? true,
> +  enableKubernetes ? true,
> +  enableRaft ? true,
> +  enableZookeeper ? true,

> Anything "downstream" should just do ++ patroni.optional-dependencies.etcd3 to get that feature.

That only works with Python packages where the Python "site packages" is still in the making, not applications.

I'm in favour of consolidating optional deps into one flag that can build `patroni` with the specified optional deps, but that'll still require downstream users to `override` the package; I don't see a way around that.
