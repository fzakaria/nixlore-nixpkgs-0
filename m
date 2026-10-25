From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Sun, 25 Oct 2026 21:03:32 +0000
Message-ID: <577983.rc4372408498@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4364133067@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4364133067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4372408498
X-GitHub-Login: kiriwalawren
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

You are right. Good catch. I have removed both.
