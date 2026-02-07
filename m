From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 13:42:26 +0000
Message-ID: <487045.rc2777560619@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777560619
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
> @@ -0,0 +1,141 @@
> [...]
> +    "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
> +    "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
> +    "-DNIX_PYTHON=${pkgsi686Linux.python311}"
> +    "-DNIX_PYTHON_LIB=${pkgsi686Linux.python311}/lib/libpython3.11.so"
> +    "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"
> +    "-DCURL_CA_PATH=${cacert}/etc/ssl/certs"
> +    "--preset=linux-release"
> +  ];

`millennium-python` is accepted as a parameter, but the CMake flags hardcode `pkgsi686Linux.python311` and `libpython3.11.so`. This makes overrides ineffective and will break when the default Python version is bumped. Use `millennium-python` for `-DNIX_PYTHON`/`-DNIX_PYTHON_LIB` and derive the libpython path from that derivation instead of hardcoding 3.11.
