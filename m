From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Thu, 11 Sep 2025 07:50:01 +0000
Message-ID: <441728.rc2339219285@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338113028@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338113028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2339219285
X-GitHub-Login: hoh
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

Thanks. I could remove this `pth` part completely.
