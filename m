From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Fri, 14 Aug 2026 21:27:16 +0000
Message-ID: <521236.rc3787269626@nixpkgs.nixlore.dev>
In-Reply-To: <521236.rc3753580479@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev> <521236.rc3753580479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236#discussion_r3787269626
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    # The default `build` script also copies its output into the Go tree, which
> +    # lies outside this source root; `build-enterprise` only runs the build.
> +    npmBuildScript = "build-enterprise";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p "$out/ui"
> +      cp -R --no-preserve=mode,ownership,timestamps out/. "$out/ui/"

I applied it, and used the same pattern in the preBuild for the second copy so both are consistent.
