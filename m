From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deploy-rs: 0-unstable-2026-02-02 -> 0-unstable-2026-07-31
Date: Sat, 01 Aug 2026 05:42:45 +0000
Message-ID: <547959.rc3694730500@nixpkgs.nixlore.dev>
In-Reply-To: <547959.patch.f8cf1b316622@nixpkgs.nixlore.dev>
References: <547959@nixpkgs.nixlore.dev> <547959.patch.f8cf1b316622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547959#discussion_r3694730500
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
> @@ -2,20 +2,23 @@
> [...]
> +    rev = "b974715a27b49fadbf3bf6d85e26bcb3109daa6d";
> +    hash = "sha256-anlq3YQDCsNrkNlu3HTg4dEIpRugwnyAVUxoPcBmA/U=";
>    };
>  
> -  cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
> +  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

Due to how upstream organizes the repo, one disadvantage of adding an updateScript is that it is possible to update to a new `rev` with no change to the rust code.
