From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Wed, 21 Jan 2026 14:24:56 +0000
Message-ID: <480738.rc2712810328@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704106674@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704106674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2712810328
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

Ah I see. Since this is an application, a lot of users aren't going to consume it in such  a way that `++ patroni.optional-dependencies.X` isn't useful. Perhaps we should have `enabledExtras ? ["etcd3"]` and select from there so that the application is easy to configure.
