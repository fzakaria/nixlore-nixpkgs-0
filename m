From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 09 Aug 2025 22:11:53 +0000
Message-ID: <428076.rc2265013403@nixpkgs.nixlore.dev>
In-Reply-To: <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265013403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -121,9 +121,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>            nix = nixVersions.stable;
>          };
> -        with_nix_2_3 = nixos-rebuild-ng.override {
> -          # oldest / minimum supported version in nixpkgs
> -          nix = nixVersions.nix_2_3;
> +        with_nix_2_24 = nixos-rebuild-ng.override {
> +          # oldest supported version in nixpkgs
> +          nix = nixVersions.nix_2_24;

As these are passthru tests, it feels reasonable to add back `with_minimum` at some point. Should we have a TODO here?
