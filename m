From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-server: 6.19.1 -> 6.19.2
Date: Thu, 19 Mar 2026 21:04:08 +0000
Message-ID: <501104.rc2962696568@nixpkgs.nixlore.dev>
In-Reply-To: <501104.rc2962347943@nixpkgs.nixlore.dev>
References: <501104@nixpkgs.nixlore.dev> <501104.rc2962347943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501104#discussion_r2962696568
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
> @@ -120,6 +120,13 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
>  
> +  # smoke test
> +  # e.g. caught missing runtime dependency being in checkInputs
> +  postCheck = ''
> +    $out/bin/devpi-server --version
> +    $out/bin/devpi-init --help &>/dev/null
> +  '';

Done in [076e9ba](https://github.com/NixOS/nixpkgs/commit/076e9ba8baad2c9a544d376309e933dbe8152405). @NickCao
