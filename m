From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:01:14 +0000
Message-ID: <436160.rc2296558174@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296558174
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    categories = [
> +      "Network"
> +      "GTK"
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nmgui = stdenv.mkDerivation rec {

Might it not make sense to build this as a `python3Packages.buildPythonApplication` ? I see upstream is almost exclusively python code, and this would simplify the creation of the environment and wrapping drastically. Keep in mind you might have to write a dummy `pyproject.toml` and vendor that in nixpkgs, upstream does not supply one itself. Alternatively, define `format = "other";` and do it yourself, kind of like you do with `mkDerivation`. Both variants have the advantage that users can chose which python version will be used by `nmgui`.

Keep in mind `buildPythonApplication` won't support the `finalAttrs` pattern, so in that case `rec` would be the way. One day, we'll get `finalAttrs` on py, but we are not there yet...
