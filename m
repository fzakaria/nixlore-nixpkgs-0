From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Wed, 12 Aug 2026 11:02:00 +0000
Message-ID: <548837.rc3765786358@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3765786358
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    tests = { inherit (nixosTests) sstorytime; };
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version=branch" ];

This looks right: https://github.com/Mic92/nix-update/blob/cf68051e7b7e08de6c707484cdcd1a53feb48e05/nix_update/__init__.py#L100
