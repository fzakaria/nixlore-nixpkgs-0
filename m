From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 16:38:33 +0000
Message-ID: <553960.rc3806070328@nixpkgs.nixlore.dev>
In-Reply-To: <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3806070328
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +      __structuredAttrs = true;
> +
> +      nativeBuildInputs = [ finalAttrs.finalPackage ];
> +
> +      buildInputs = [ fmt ];
> +
> +      env.MODE = "spt";

Any reason to include a `spt` target as test instead of a `hvt` target?

The `hvt` target seems more popular, as least [upstream only builds][1] `hvt` targets for all unikernels.

So I suggest replacing `spt` with `hvt`.  Alternatively, I do not think it is too hard to include more than one targets in the test.

[1]: https://builds.robur.coop/
