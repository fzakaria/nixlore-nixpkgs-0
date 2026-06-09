From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-upgrades: init at 3.1.0
Date: Tue, 09 Jun 2026 17:50:54 +0000
Message-ID: <527574.rc3382749521@nixpkgs.nixlore.dev>
In-Reply-To: <527574.patch.579fdbf6952a@nixpkgs.nixlore.dev>
References: <527574@nixpkgs.nixlore.dev> <527574.patch.579fdbf6952a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527574#discussion_r3382749521
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-upgrades/package.nix b/pkgs/by-name/ca/cargo-upgrades/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "kornelski";
> +    repo = "cargo-upgrades";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-RRH71+BdKCfLD5DnlQzTJYPbZS6G4E/NvXrC51iPTYs=";
> +  };
> +  cargoHash = "sha256-FSDjHrRZy4Nn3XYXSJuz46FjGDqn+NfD89koGGKURPw=";
> +  doCheck = false; # 1 test fails at the current revision, but its not fatal and the main binary works as expected;

Ideally you'd fix the failing test in an MR upstream and re-use the patch here. If that's not practicable you should disable the one failing test rather than all of them.
