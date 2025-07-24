From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 16:15:58 +0000
Message-ID: <428076.rc2228968243@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2228728721@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2228728721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2228968243
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -234,21 +208,9 @@ lib.makeExtensible (
> [...]
> -        in
> -        if !self ? ${attribute} then
> -          throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
> -        else
> -          nix;
> +      # Lix has forked from Nix 2.18 and exposes its `builtins.nixVersion` as "2.18.3-lix".
> +      # Thus, this is technically the minimum supported nix version.
> +      minimum = pkgs.lix;

Lix is never going to change builtins.nixVersion so "good luck. it should be observably identical at least until we have builtins.features"! We saw it as a compat hazard in the very early days and hard-coded it permanently and we don't intend to violate that contract of "you can't detect it? you can't add it".

You might realize a pattern of us being a stick in the mud about a strong compat policy, which is directly descending from Lix being influenced by the former nixpkgs nix package maintainers to be what they *wished* was the package in pkgs.nix if they could get away with doing that politically (e.g. see biases on this issue that result from composition of the SC).
