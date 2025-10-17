From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Fri, 17 Oct 2025 11:13:14 +0000
Message-ID: <448561.rc2439404889@nixpkgs.nixlore.dev>
In-Reply-To: <448561.rc2423296279@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.rc2423296279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2439404889
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +  versionMajor = "2";
> +  versionMinor = "1";
> +  versionRel = "44";
> +
> +  inherit components;
> +
> +  # Figured out by looking at autoPatchelfHook failure output
> +  depsByComponent = rec {

This doesn't work well with `finalAttrs`, because `depsByComponent` aren't a derivation argument.
