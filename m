From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-cursors-recolored: init at 2023-10-03
Date: Sat, 09 Aug 2025 13:29:48 +0000
Message-ID: <432246.rc2264708378@nixpkgs.nixlore.dev>
In-Reply-To: <432246.r3102955542@nixpkgs.nixlore.dev>
References: <432246@nixpkgs.nixlore.dev> <432246.r3102955542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432246#discussion_r2264708378
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-cursors-recolored/package.nix b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  draculaColorVariants ? [ ],
> +  gruvboxColorVariants ? [ ],
> +  originalColorVariants ? [ ],
> +}:
> +
> +let
> +  pname = "qogir";
> +  version = "2024-10-03";

Looks like upstream has some weird versioning system.

Please review the [package versioning guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning):
- The version attribute _must_ start with a digit.
- If we're tracking a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the fetched commit. The date must be in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) "YYYY-MM-DD" format.
  - If a project has no suitable preceding releases, then the latest upstream version in the above schema should be `0`.
