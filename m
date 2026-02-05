From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: Make `base.nix` and `package.nix` not know about `wineRelease`
Date: Thu, 05 Feb 2026 21:40:48 +0000
Message-ID: <487421.rc2771271867@nixpkgs.nixlore.dev>
In-Reply-To: <487421.patch.1fe346227689@nixpkgs.nixlore.dev>
References: <487421@nixpkgs.nixlore.dev> <487421.patch.1fe346227689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487421#discussion_r2771271867
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
> @@ -47,44 +47,82 @@
> [...]
> +  sources = callPackage ./sources.nix { };
> +
> +  # Map user-facing release names to sources, pname suffix, and staging flag
> +  releaseInfo = {
> +    stable = {
> +      src = sources.stable;
> +      pnameSuffix = "";
> +      forceGnu17 = false;

The `= false;` lines are superfluous
