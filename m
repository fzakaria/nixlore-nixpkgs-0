From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Tue, 16 Dec 2025 18:15:28 +0000
Message-ID: <453694.rc2624273031@nixpkgs.nixlore.dev>
In-Reply-To: <453694.rc2623802222@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.rc2623802222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2624273031
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  # https://github.com/NixOS/nixpkgs/blob/1e1947e8b7962c914b725e8b821e311229e632ae/doc/packages/fuse.section.md?plain=1#L10
> +  pythonImportsCheck = lib.optionals stdenv.hostPlatform.isLinux [ "mfusepy" ];
> +
> +  meta = {
> +    description = "Ctypes bindings for the high-level API in libfuse 2 and 3";
> +    homepage = "https://github.com/mxmlnkn/mfusepy";
> +    license = lib.licenses.isc;

Why do this? It actually supports macOS, it just doesn't allow running tests in a sandbox.
