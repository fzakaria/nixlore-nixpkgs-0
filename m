From: "jdelacroix" <jdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Sun, 29 Mar 2026 16:40:12 +0000
Message-ID: <504152.rc3006439046@nixpkgs.nixlore.dev>
In-Reply-To: <504152.rc3005804816@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev> <504152.rc3005804816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#discussion_r3006439046
X-GitHub-Login: jdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow5/package.nix b/pkgs/by-name/fl/flow5/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    openblas
> +    openblas.dev
> +    gmsh
> +  ];
> +
> +  # qmakeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  configurePhase = ''

Thank you! Moved it all into `preConfigure` and added `qmake` to `nativeBuildInputs`, so I didn't need a `postConfigure` hook.
