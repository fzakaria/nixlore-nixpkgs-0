From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 09:30:16 +0000
Message-ID: <538524.rc3535197561@nixpkgs.nixlore.dev>
In-Reply-To: <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3535197561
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

Probably, the update script won't work there and needs something custom to update the `webui-package-lock.json`, take care of the subpackage, and the hashes in it, etc.
