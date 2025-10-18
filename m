From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Sat, 18 Oct 2025 01:18:52 +0000
Message-ID: <445120.rc2441500839@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2423254820@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2423254820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2441500839
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/wrapped.nix b/pkgs/by-name/id/idris2/wrapped.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "idris2-wrapped";
> +
> +  paths = [ idris2-unwrapped ] ++ extraPackages;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/idris2" \

There's no need to add it as a default on the wrapper. The compiler builds into itself a default so the behavior is already as-described without the ENV var being set by the wrapper.
