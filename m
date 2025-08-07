From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.13.2 -> 6.0.0
Date: Thu, 07 Aug 2025 20:50:46 +0000
Message-ID: <429266.rc2261370643@nixpkgs.nixlore.dev>
In-Reply-To: <429266.rc2258245245@nixpkgs.nixlore.dev>
References: <429266@nixpkgs.nixlore.dev> <429266.rc2258245245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429266#discussion_r2261370643
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "share/paraview/doc")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ${doc} $out/share/paraview/doc/${doc.name}
> +    mkdir -p $out/share/paraview/examples
> +    tar --strip-components=1 -xzf ${examples} -C $out/share/paraview/examples
> +    python -m compileall -s $out $out/${vtk-full.vtkPackages.python3Packages.python.sitePackages}

Sure, tested with local build. Byte code are generated with pythonRecompileBytecodeHook.
