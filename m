From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Tue, 04 Aug 2026 16:53:09 +0000
Message-ID: <544993.rc3714528069@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3686973564@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3686973564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3714528069
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  rocq-core,
> +  version ? null,
> +}:
> +
> +mkRocqDerivation rec {
> +  pname = "rocqide-server";
> +  owner = "rocq-prover";
> +  inherit version;

Finally properly fixed, this was a bit weirdly due to directly reusing `rocq-core.src`. It made the `mkRocqDerivation` fetcher fall into the `case = isString`, causing to set the package version as `-dev` even though it fetched the correct `src` version (i.e. not the latest master called "dev").

see <https://github.com/NixOS/nixpkgs/blob/f243cdcc7871f7aadf39ce410eced9a98f86f3f8/pkgs/build-support/rocq/meta-fetch/default.nix#L189> for more details. I should probably open an issue about it.
