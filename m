From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Wed, 27 Aug 2025 11:53:29 +0000
Message-ID: <436160.rc2303702249@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2301630131@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2301630131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2303702249
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmcli/default.nix b/pkgs/development/python-modules/nmcli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    wheel
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace nmcli/_system.py \
> +    --replace-fail "c = ['sudo', 'nmcli'] if self._use_sudo else ['nmcli']" \
> +                   "c = ['sudo', '${lib.getExe' networkmanager "nmcli"}'] if self._use_sudo else ['${lib.getExe' networkmanager "nmcli"}']"
> +  '';

I've changed it to use replaceVars, it's looking good to me:

on build of nmcli _system.py points to /nix/store/lm25vcqy93yb91y6xhdz1w3p0p018wwc-networkmanager-1.52.1/bin/nmcli which is correct
