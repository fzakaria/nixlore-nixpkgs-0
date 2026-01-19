From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 10:11:42 +0000
Message-ID: <479322.rc2704103288@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.32d0401736c7@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.32d0401736c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2704103288
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
> @@ -0,0 +1,86 @@
> [...]
> +      gnutar
> +      gzip
> +    ];
> +
> +    passthru.tests.get-version =
> +      result:
> +      bash.runCommand "${pname}-get-version-${version}" { } ''
> +        ${result}/bin/xz --version

Likewise this should probably use `lib.getExe` and `mainProgram`.
