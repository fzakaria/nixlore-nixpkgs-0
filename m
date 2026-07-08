From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 02:59:20 +0000
Message-ID: <538524.rc3540942767@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535197561@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535197561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3540942767
X-GitHub-Login: hatch01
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

Look good. Did you try to downgrade to 0.2.1 and then update with the script to confirm this works as expected?
Probably with something like: `nix-shell maintainers/scripts/update.nix --argstr package nanobot `
