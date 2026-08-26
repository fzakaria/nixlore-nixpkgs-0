From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions-languageserver: init at 0.3.61
Date: Wed, 26 Aug 2026 14:23:08 +0000
Message-ID: <556714.rc3863738234@nixpkgs.nixlore.dev>
In-Reply-To: <556714.rc3862627703@nixpkgs.nixlore.dev>
References: <556714@nixpkgs.nixlore.dev> <556714.rc3862627703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556714#discussion_r3863738234
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "actions-languageserver";
> +  version = "0.3.61";
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/@actions/languageserver/-/languageserver-${finalAttrs.version}.tgz";
> +    hash = "sha256-0VJyUGTGT4YtpRWM1jDUxnlz7ftYvauqRAVP/vA7nQM=";
> +  };

I used the published npm tarball because it's upstream’s official release artifact and already contains the bundled CLI produced by their release process. Building from the repository would require patching the root package-lock.json (because its rest-api-description Git dependency lacks an integrity hash), building four interdependent workspaces, and handling their symlinked installation layout. Using the published artifact avoids those workarounds and keeps the derivation smaller and simpler.

if a source build is still preferred, I can switch to using the release tag and use the lockfile-cleanup and workspace-build approach from #477307
