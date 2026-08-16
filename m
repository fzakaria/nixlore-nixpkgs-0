From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:50:57 +0000
Message-ID: <490985.rc3792679968@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792679968
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +        ;
> +
> +      # Every single published Traefik plugin starts its version string with 'v'.
> +      url = "https://plugins.traefik.io/public/download/${moduleName}/v${version}";
> +      extension = "zip";
> +      stripRoot = false;
> +
> +      postFetch = ''

Can this phase be made to be more efficient somehow? I'm not sure exactly what the goals are (what the folder structure is before it starts vs. what the goal is), but I think there should be a more elegant solution. If you give me a `tree` of the before/after I might have some suggestions
