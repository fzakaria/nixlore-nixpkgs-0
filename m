From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] antigravity-cli: init at 1.0.1
Date: Sat, 23 May 2026 09:18:07 +0000
Message-ID: <522841.rc3292516155@nixpkgs.nixlore.dev>
In-Reply-To: <522841.patch.b05e76213925@nixpkgs.nixlore.dev>
References: <522841@nixpkgs.nixlore.dev> <522841.patch.b05e76213925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841#discussion_r3292516155
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    glibc
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

It would make sense to run [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) imho, it might catch missing dependencies early.
