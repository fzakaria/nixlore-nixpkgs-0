From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: improve cache directory patch
Date: Mon, 24 Nov 2025 16:35:02 +0000
Message-ID: <463671.rc2556990297@nixpkgs.nixlore.dev>
In-Reply-To: <463671.rc2548907065@nixpkgs.nixlore.dev>
References: <463671@nixpkgs.nixlore.dev> <463671.rc2548907065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463671#discussion_r2556990297
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
> @@ -68,6 +61,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # bundled runtimes
> +    for bundle in node_modules/next/dist/compiled/next-server/*.runtime.prod.js; do
> +      substituteInPlace "$bundle" \
> +        --replace-fail 'this.serverDistDir=e.serverDistDir' \
> +                       'this.serverDistDir=(process.env.NIXPKGS_HOMEPAGE_CACHE_DIR||"/var/cache/homepage-dashboard")+"/homepage"'
> +    done
> +  '';

I think both preBuild and postPatch is OK here.
