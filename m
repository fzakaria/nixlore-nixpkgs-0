From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Sat, 13 Dec 2025 13:38:12 +0000
Message-ID: <469788.rc2616312911@nixpkgs.nixlore.dev>
In-Reply-To: <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2616312911
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -470,14 +470,9 @@ buildGoModule (finalAttrs: {
> [...]
> -          let
> -            k3s_version = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
> -          in
> -          lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
> +        versionedPackage = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor k3sVersion);
>        in
> -      mkTests k3sVersion;
> +      lib.filterAttrs (name: _: lib.hasSuffix versionedPackage name) nixosTests.k3s.all;

We should revert this now that there is an .all attr, that way the test names stay the same.
