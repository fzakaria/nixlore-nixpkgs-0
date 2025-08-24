From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:08:23 +0000
Message-ID: <436160.rc2296560588@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296560588
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +        };
> +
> +        pyproject = true;
> +
> +        postPatch = ''
> +          substituteInPlace nmcli/_system.py \
> +            --replace-fail "['nmcli']" "['${networkmanager}/bin/nmcli']" \
> +            --replace-fail "'nmcli']" "'${networkmanager}/bin/nmcli']"

Nit:
`${networkmanager}/bin/nmcli` -> `${lib.getExe' networkmanager "nmcli"}`

`getExe` and `getExe'` are a bit more robust when someone splits package outputs. Nix stringification is weird and i hate to rely on it. But this does work, so i won't block on this detail.
