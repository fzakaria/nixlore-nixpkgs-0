From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Thu, 19 Feb 2026 21:32:10 +0000
Message-ID: <485482.rc2830268639@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.529c164eab95@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.529c164eab95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2830268639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cutie/default.nix b/pkgs/development/python-modules/cutie/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # https://docs.python.org/3/whatsnew/3.12.html#whatsnew312-removed-imp
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "import imp" "import types" \
> +      --replace-fail \
> +        'cutie = imp.new_module("cutie")' \
> +        'cutie = types.ModuleType("cutie")'
> +  '';

Should be above `build-system` (right after `src`).
