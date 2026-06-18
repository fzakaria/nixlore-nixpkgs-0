From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray-rules-dat: use finalAttrs; modernize; 202606122311 -> 202606172318
Date: Thu, 18 Jun 2026 13:05:46 +0000
Message-ID: <532885.rc3435982231@nixpkgs.nixlore.dev>
In-Reply-To: <532885.patch.2a8479b3e1eb@nixpkgs.nixlore.dev>
References: <532885@nixpkgs.nixlore.dev> <532885.patch.2a8479b3e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532885#discussion_r3435982231
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
> @@ -1,37 +1,48 @@
> [...]
> -  inherit version;
> +  version = "202606172318";
> +
>    __structuredAttrs = true;
>    strictDeps = true;
> -  dontUnpack = true;
> +
> +  phases = [ "installPhase" ];

Wait, this is bad.  dont* should still be used if that phase does anything, or simply not set anything if it doesn't.

https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-phases

> It is discouraged to set this variable, as it is easy to miss some important functionality hidden in some of the less obviously needed phases (like fixupPhase which patches the shebang of scripts). Usually, if you just want to add a few phases, it’s more convenient to set one of the *Phases variables below.
