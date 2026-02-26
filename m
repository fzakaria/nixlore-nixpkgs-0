From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosspatch: init at 1.1.5
Date: Thu, 26 Feb 2026 19:46:18 +0000
Message-ID: <494465.rc2860980828@nixpkgs.nixlore.dev>
In-Reply-To: <494465.patch.f050240f8f65@nixpkgs.nixlore.dev>
References: <494465@nixpkgs.nixlore.dev> <494465.patch.f050240f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494465#discussion_r2860980828
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosspatch/package.nix b/pkgs/by-name/cr/crosspatch/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    tag = version;
> +  };
> +
> +  patchedSrc = runCommand "patch-src" { } ''
> +    mkdir "$out"
> +    cp -r "${src}/src" "$out/src"
> +    substituteInPlace "$out/src/PakInspector.py" --replace 'possible_paths = _possible_parser_paths()' 'possible_paths = ["${lib.getExe crosspatchParser}"]'
> +  '';

if you do go with the stdenv builder this could be in the `postPatchPhase`
