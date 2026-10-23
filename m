From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Fri, 23 Oct 2026 20:52:47 +0000
Message-ID: <577983.rc4364133067@nixpkgs.nixlore.dev>
In-Reply-To: <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4364133067
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # Upstream's Dockerfile builds the UI with this placeholder base path and
> +    # rewrites it at container start; it is removed again in installPhase
> +    echo "VITE_BASE_PATH=/__PATH_PREFIX__" >> apps/ui/.env

[Upstream sets](https://github.com/Maintainerr/Maintainerr/blob/518078a712c8223b32e4d5817c8a90851c6c0743/apps/ui/vite.config.ts#L12) `VISE_BASE_PATH` as `''`.

Maybe I don't fully grasp it but I'm pretty sure you can drop this as well as the `sed -i` [down there](https://github.com/NixOS/nixpkgs/pull/577983/changes#diff-770cb0ff89b410311178c52b9865d48f8c06e182d56b76beacb18da399edd61eR120).
