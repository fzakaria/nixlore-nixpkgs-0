From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: fix METADATA version
Date: Mon, 27 Jul 2026 15:07:29 +0000
Message-ID: <546275.rc3658415864@nixpkgs.nixlore.dev>
In-Reply-To: <546275.rc3658110088@nixpkgs.nixlore.dev>
References: <546275@nixpkgs.nixlore.dev> <546275.rc3658110088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546275#discussion_r3658415864
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
> @@ -93,12 +92,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell --pure -i bash -p curl cacert jq nix-update git
> +    set -xeuo pipefail
> +
> +    version=$(curl -s https://pypi.org/pypi/pygame-gui/json | jq -r '.info.version')
> +    nix-update --version "$version" python3Packages.pygame-gui
> +  '';

it would work if we use pypi as the source, but the github tags look like `v_0614`, and IIRC the python updater was changed to nix-update?
