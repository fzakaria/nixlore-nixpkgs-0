From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 12 Jan 2026 13:50:20 +0000
Message-ID: <454600.rc2682361993@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2682361993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon-wg/package.nix b/pkgs/by-name/ny/nylon-wg/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postPatch =
> +    # Replace `Exec("ip"` on linux with absolute path
> +    lib.optionalString stdenv.isLinux ''
> +      substituteInPlace core/sys_linux.go \
> +          --replace-fail "Exec(\"ip\"" "Exec(\"${iproute2}/bin/ip\""

```suggestion
        --replace-fail "Exec(\"ip\"" "Exec(\"${iproute2}/bin/ip\""
```
we use 2 spaces in packages to indent
