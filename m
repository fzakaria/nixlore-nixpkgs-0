From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 24 Nov 2025 08:31:44 +0000
Message-ID: <453976.rc2555120439@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2555120439
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    # Wait for typesense to finish starting.
> +    timeout 20 bash -c '
> +      while ! curl -s --fail localhost:8108/health; do sleep 1; done
> +    ' || false
> +  '';
> +  postCheck = ''
> +    kill $typesense_pid
> +  '';

This more looks like a integration check which should be implemented as a package test instead of being part of package build process.
