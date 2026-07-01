From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 09:18:37 +0000
Message-ID: <537279.rc3504684275@nixpkgs.nixlore.dev>
In-Reply-To: <537279.rc3504673528@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.rc3504673528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3504684275
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,39 @@
> [...]
> +The usage of functions not within the required features list has to be done with care.
> +In general, packages must not use the newer builtin themselves.
> +Instead, `lib` can utilize these functions to improve the efficiency of existing functions, while still providing a fallback implementation in Nix for older versions.
> +
> +```nix
> +{
> +  # In lib
> +  addOne = builtins.addOne or (x: x + 1); # implementation without new builtins

Maybe place the example first. This is policy so it might not as strictly need to follow the examples first convention. It might still make sense to show the example first before diving into the policy details.
