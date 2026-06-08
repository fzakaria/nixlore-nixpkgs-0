From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umap: switch to finalAttrs, add strictDeps and structuredAttrs, add umapDeps to fix eval
Date: Mon, 08 Jun 2026 22:30:17 +0000
Message-ID: <529600.rc3376725167@nixpkgs.nixlore.dev>
In-Reply-To: <529600.rc3376193907@nixpkgs.nixlore.dev>
References: <529600@nixpkgs.nixlore.dev> <529600.rc3376193907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529600#discussion_r3376725167
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
> @@ -57,6 +41,29 @@ python.pkgs.buildPythonApplication rec {
>      ]
>      ++ django-storages.optional-dependencies.s3;

It's a workaround for a quirk in how buildPythonApplication handles the dependencies attribute.

Because the Python builder intercepts dependencies and translates it into propagatedBuildInputs, the attribute is stripped out and never actually makes it to the underlying stdenv.mkDerivation.

Since we need to reference this exact same list of packages in three places (dependencies, passthru.pythonPath, and postInstall), trying to use finalAttrs.dependencies causes an attribute 'dependencies' missing evaluation error. Moving it to a let binding outside the finalAttrs block is the cleanest way to share the list across those phases without evaluation failing.
