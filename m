From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 11:35:46 +0000
Message-ID: <458599.rc2494089541@nixpkgs.nixlore.dev>
In-Reply-To: <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2494089541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # This works around the issue
> +  HOME = "/tmp/fakehome";
> +
> +  makeFlags = [ "MCABAL=$(out)" ];
> +  buildFlags = [ "bootstrap" ];
> +
> +  passthru.tests = {
> +    hello-world = (import ./test-hello-world.nix) { inherit stdenv microhs writeTextDir; };

How about we just use `callPackage` here?


```suggestion
    hello-world = callPackage ./test-hello-world.nix { microhs = finalAttrs.finalPackage; };
```

Also note the override for `microhs`, which is better to use the `finalPackage` - because that will allow `(microhs.override {... }).tests.hello-world` to actually test the overridden compiler.
