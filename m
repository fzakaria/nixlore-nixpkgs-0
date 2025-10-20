From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: 0.25.1 -> 0.29.1
Date: Mon, 20 Oct 2025 12:41:46 +0000
Message-ID: <453700.rc2444901151@nixpkgs.nixlore.dev>
In-Reply-To: <453700.patch.3f4b707ea89f@nixpkgs.nixlore.dev>
References: <453700@nixpkgs.nixlore.dev> <453700.patch.3f4b707ea89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453700#discussion_r2444901151
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -113,6 +119,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        attrPath = "quint.quint-evaluator";
> +        extraArgs = [
> +          "--version"
> +          "skip"
> +        ];
> +      })
> +      (writeShellScript "update-apalacheDist" ''
> +        latestVersion=$(${lib.getExe curl} --fail --location --silent https://api.github.com/repos/apalache-mc/apalache/releases/latest | ${lib.getExe jq} '.tag_name | ltrimstr("v")' --raw-output)

Maybe getting the latest version is not the best. We should get the version that [Quint expects](https://github.com/informalsystems/quint/blob/v0.29.0/quint/src/apalache.ts#L111), otherwise it will download the version on it's own which we are trying to avoid.

If there's anything on the Quint side I can do to make this required versions (Apalache and Evaluator) easier to find, let me know and I can do it
