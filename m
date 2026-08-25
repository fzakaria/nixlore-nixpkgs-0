From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] donetick: init at 0.1.76
Date: Tue, 25 Aug 2026 23:41:00 +0000
Message-ID: <551607.rc3858445672@nixpkgs.nixlore.dev>
In-Reply-To: <551607.patch.7053342ca42e@nixpkgs.nixlore.dev>
References: <551607@nixpkgs.nixlore.dev> <551607.patch.7053342ca42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551607#discussion_r3858445672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/donetick/frontend.nix b/pkgs/by-name/do/donetick/frontend.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Upstream package-lock.json is broken. We also need to remove
> +  # dev-dependencies whose build scripts try to access the network,
> +  # so we vendor both files
> +  postPatch = ''
> +    cp ${./package.json} package.json
> +    cp ${./package-lock.json} package-lock.json
> +  '';

Can't we patch that with jq?
