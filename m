From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyflic-ble: init at 0.2.6
Date: Tue, 17 Nov 2026 13:28:46 +0000
Message-ID: <589313.rc4600226165@nixpkgs.nixlore.dev>
In-Reply-To: <589313.patch.9431b1fd2412@nixpkgs.nixlore.dev>
References: <589313@nixpkgs.nixlore.dev> <589313.patch.9431b1fd2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589313#discussion_r4600226165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyflic-ble/default.nix b/pkgs/development/python-modules/pyflic-ble/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-AMQ0vSGCl7d/unYSK6y+Xn6ZfYaKXU+dKD0yipvWyF4=";
> +  };
> +
> +  # The release tag contains stale version metadata.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "0.2.5"' 'version = "${finalAttrs.version}"'
> +  '';

We should use the patch version hook for this instead
