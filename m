From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Tue, 21 Oct 2025 12:50:03 +0000
Message-ID: <447741.rc2448106488@nixpkgs.nixlore.dev>
In-Reply-To: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2448106488
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = version;
> +    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cppo ];
> +  buildInputs = [

@vbgl is there a convention on when to use `buildInputs` vs `propagatedBuildInputs` in OCaml package set?

Say if a packages is only meant to be used as an executable (i.e. should never be used as a library), we pull dependencies in via `buildInputs`, or for all scenarios we should just stick with `propagatedBuildInputs`?
