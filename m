From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: fix meta.position
Date: Wed, 22 Oct 2025 20:07:29 +0000
Message-ID: <454659.rc2453225720@nixpkgs.nixlore.dev>
In-Reply-To: <454659.rc2453204448@nixpkgs.nixlore.dev>
References: <454659@nixpkgs.nixlore.dev> <454659.rc2453204448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454659#discussion_r2453225720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -144,6 +144,8 @@ let
>  
>        passthru = { inherit tests; };
>  
> +      # The recursiveUpdate below breaks default meta.position, so manually override it.
> +      pos = __curPos;

> Or have I misunderstood and `pos` is actually a special attr recognized by `mkDerivation`, which it uses internally when defining `meta.position`?

Yes, correct, it's specially handled. Passed through to `check-meta.nix` and then turned into `meta.position`.

> This specific file doesn't actually need `recursiveUpdate`; it has no nested attrs[1](#user-content-fn-1-2bd23d4cafa9b52a9ec4a2989cc9026a) in it's `meta`, so a normal `//` would be fine.

I saw this, too, but didn't want to change it, assuming that the maintainers might need to use it again in the future or so.
