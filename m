From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmapautomator: init at 0-unstable-2021-04-10
Date: Tue, 11 Nov 2025 22:45:39 +0000
Message-ID: <460296.rc2516056914@nixpkgs.nixlore.dev>
In-Reply-To: <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
References: <460296@nixpkgs.nixlore.dev> <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460296#discussion_r2516056914
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmapautomator/package.nix b/pkgs/by-name/nm/nmapautomator/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # Runtime dependencies
> +  propagatedBuildInputs = [
> +    nmap
> +    coreutils
> +    gawk
> +  ]
> +  ++ lib.optionals withFullDeps (
> +    with pkgs;

I would probably get these directly from the function parameters instead of the `pkgs` set. This would make it easier to override dependencies individually.
