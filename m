From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Tue, 20 Jan 2026 18:50:55 +0000
Message-ID: <480738.rc2709665246@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704106674@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704106674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2709665246
X-GitHub-Login: de11n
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

The point of optional dependencies is that it is the job of *downstream* packages to "install" them if they want the extra features. This shows up in `requirements.txt` as something like `patroni[etcd3]` which means "I need patroni and the extra packages it needs for the etcd3 feature." We should not be encouraging downstream packages to `override` this package to change its propagated dependencies. Anything "downstream" should just do `++ patroni.optional-dependencies.etcd3` to get that feature. We could improve that interface, but using `enable*` flags isn't the right way.
