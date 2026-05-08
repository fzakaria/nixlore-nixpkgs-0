From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-parallel: 1.21.0 -> 1.22.0, fix tests, use `__structuredAttrs`
Date: Fri, 08 May 2026 17:44:54 +0000
Message-ID: <516212.rc3210394011@nixpkgs.nixlore.dev>
In-Reply-To: <516212.patch.d1da3417e435@nixpkgs.nixlore.dev>
References: <516212@nixpkgs.nixlore.dev> <516212.patch.d1da3417e435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516212#discussion_r3210394011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -1,38 +1,35 @@
> [...]
> -  cargoHash = "sha256-g2R3dEvDv3uzZVXBFvsCoX/M0XuHhoE/mMHni6qEN1g=";
> +  cargoHash = "sha256-uFx0Sli6uwmhHKQoT1aX0S5NwuWLu3M6g5pQYYpAsEI=";
>  
> -  postPatch = ''
> -    substituteInPlace tests/dummy_shell.sh \
> -      --replace-fail "/bin/bash" "${bash}/bin/bash"
> -  '';
> +  checkInputs = [ bash ];

```suggestion
  checkInputs = [ bashNonInteractive ];
```
