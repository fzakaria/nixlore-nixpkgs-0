From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: remove thumbnailer absolute path patch
Date: Fri, 17 Jul 2026 09:57:48 +0000
Message-ID: <542809.rc3602192576@nixpkgs.nixlore.dev>
In-Reply-To: <542809.rc3602029394@nixpkgs.nixlore.dev>
References: <542809@nixpkgs.nixlore.dev> <542809.rc3602029394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542809#discussion_r3602192576
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -138,12 +138,6 @@ freecad-utils.makeCustomizable (
>          "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
>        ];
>  
> -    postInstall = ''
> -      substituteInPlace $out/share/thumbnailers/FreeCAD.thumbnailer \
> -        --replace-fail "TryExec=freecad-thumbnailer" "TryExec=$out/bin/freecad-thumbnailer" \
> -        --replace-fail "Exec=freecad-thumbnailer" "Exec=$out/bin/freecad-thumbnailer"

This wouldn't match anything since the path is already an absolute one.
