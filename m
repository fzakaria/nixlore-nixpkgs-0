From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Sat, 13 Jun 2026 20:15:13 +0000
Message-ID: <516105.rc3408548832@nixpkgs.nixlore.dev>
In-Reply-To: <516105.rc3408512655@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.rc3408512655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3408548832
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/dashboard.nix b/pkgs/by-name/fr/frp/dashboard.nix
> @@ -0,0 +1,34 @@
> [...]
> +      sourceRoot = "source/web";
> +
> +      buildPhase = ''
> +        runHook preBuild
> +        cd ${name}
> +        npm run build
> +        runHook postBuild
> +      '';

The package.lock file is located in what is currently the sourceRoot (it's shared by both the client and server). For some reason that I do not recall, it only works this way. I'll have implemented your proposal in the next commit.
