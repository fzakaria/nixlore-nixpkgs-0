From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Thu, 25 Sep 2025 20:25:45 +0000
Message-ID: <442910.rc2380248737@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2349176943@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2349176943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2380248737
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -60,16 +335,246 @@ in
> [...]
> +        vendor = "sha256-Wm1dmaIYdH/MNwyRNc2zt1usolxMrV613sBB9UZK5eo=";
> +      };
> +      viewer = {
> +        src = "sha256-blGc7cFIdvAU6a6+Cm3D02s5Q0QAZ5LNbaXc13Zxbuk=";
> +        npmDeps = "sha256-re4NIwRkO32XH7x1eI1MyC9yw1gctkbQU00terJeVnA=";
> +        vendor = "sha256-n3OFunMgG6iDY8Vd3kJFhMhA30aAMgTLNTiwpP/uDKs=";
> +      };
> +    };

I added a script that generates the hashes for src and npmDeps, but there is no prefetch-composer-deps or similar. I'll have a look on how it's done, but it must be possible to precompute the desired hash for composer.lock file. Then updating the hashes will just take some time, but no manual work.
With that in place, we might even be able to have a proper updateScript at some point :thinking:
