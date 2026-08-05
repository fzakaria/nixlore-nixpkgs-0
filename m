From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 13:46:32 +0000
Message-ID: <547171.rc3721090088@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3718998152@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3718998152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721090088
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
> @@ -0,0 +1,197 @@
> [...]
> +      pkgs:
> +      pkgs.writeScript "deploy" ''
> +        #!/bin/sh
> +        set -euo pipefail
> +        ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
> +          # set -euo pipefail # <- Can't do this because it might not be bash :(
> +          # Not atomic hhhhh. A better implementation would not do it like this!
> +          rm -rf "${cfg.targetDirectory}"

good point!
