From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Wed, 10 Sep 2025 23:08:24 +0000
Message-ID: <441728.rc2338113028@nixpkgs.nixlore.dev>
In-Reply-To: <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2338113028
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -89,6 +91,19 @@ buildPythonPackage rec {
> [...]
> +  propagatedBuildInputs = [ stdenv.cc.cc ];
> +
> +  postInstall = ''
> +    # Provide a C/C++ compiler to Triton's runtime JIT.
> +    # A .pth file executes at interpreter startup and sets env only if not already set.
> +    cat > $out/${python.sitePackages}/_unsloth_cc.pth <<'PY'
> +import os
> +os.environ.setdefault("CC", "${stdenv.cc.cc}/bin/cc")

Interesting trick, but may lead to surprising behaviour? The environment variable would be set automatically for all python processes if unsloth is merely part (possibly unused) of their closure

Also from my reading of https://docs.python.org/3/library/site.html, only the lines actually beginning with `import` are "executed", so you probably meant to split by `;`?
