From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 14:29:25 +0000
Message-ID: <487944.rc2867519760@nixpkgs.nixlore.dev>
In-Reply-To: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev> <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#discussion_r2867519760
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -4,6 +4,7 @@
>    pkgs ? import nixpkgs.outPath { },
>    nix ? pkgs.nix,
>    lib-tests ? import ../../lib/tests/release.nix { inherit pkgs; },
> +  supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),

As of https://github.com/NixOS/nixpkgs/pull/492103 this has moved to `pkgs/top-level/release-supported-systems.json`

```suggestion
  supportedSystems ? builtins.fromJSON (builtins.readFile ./release-supported-systems.json),
```
