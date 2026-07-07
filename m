From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:28 +0000
Message-ID: <538524.rc3536928467@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535197561@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535197561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536928467
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    # testers.testVersion cannot be used; check for the version substring.
> +    tests.version =
> +      runCommand "${pname}-test-version" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
> +        ''
> +          ${lib.getExe finalAttrs.finalPackage} --version | grep -F "${version}"
> +          touch $out
> +        '';
> +    updateScript = nix-update-script {

Replaced with a custom `update.sh` that bumps version and src hash, regenerates `webui-package-lock.json` via `npm install --package-lock-only`, and recomputes `npmDepsHash` with `NPM_FETCHER_VERSION=2`.
