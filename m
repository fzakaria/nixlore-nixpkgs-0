From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 06:58:01 +0000
Message-ID: <538524.rc3541859820@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535197561@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535197561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3541859820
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

Yes — downgraded to 0.2.1 and re-ran the script. It bumped the version back to 0.2.2, recomputed the source hash (which matches the committed `sha256-Q6Kj…` exactly), regenerated `webui-package-lock.json`, and rewrote `npmDepsHash` consistently. The regenerated lockfile resolves to slightly older transitive versions than the committed one (npm resolution drift), but both are internally consistent and build.
