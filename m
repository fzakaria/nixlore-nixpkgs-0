From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 07:58:41 +0000
Message-ID: <558704.rc4023762497@nixpkgs.nixlore.dev>
In-Reply-To: <558704.rc4022999654@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.rc4022999654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4023762497
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +        assert bridge is not None, error"
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = ./update.sh;

Good call — I dropped the hand-written `update.sh` (and the separate `hashes.json`) in favor of `nix-update-script { }`, with the version and hash inlined in `package.nix` so nix-update can rewrite them.
