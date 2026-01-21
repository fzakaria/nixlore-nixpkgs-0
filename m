From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Wed, 21 Jan 2026 15:16:03 +0000
Message-ID: <480738.rc2713031248@nixpkgs.nixlore.dev>
In-Reply-To: <480738.rc2704106674@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.rc2704106674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2713031248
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

I've removed the `enableX` flags in favour of `extras ? [ ]` similar to [`streamlink`](https://github.com/NixOS/nixpkgs/blob/d8f7d884f66e48bc035863f3ac50933b6ffd55e0/pkgs/by-name/st/streamlink/package.nix#L7-L9). I have custom defaults here, but I'm fine with changing the default to "all" similar to how [`browsr`](https://github.com/NixOS/nixpkgs/blob/d8f7d884f66e48bc035863f3ac50933b6ffd55e0/pkgs/by-name/br/browsr/package.nix#L6) does it.
