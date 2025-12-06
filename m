From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Sat, 06 Dec 2025 20:58:25 +0000
Message-ID: <458599.rc2595445317@nixpkgs.nixlore.dev>
In-Reply-To: <458599.rc2590334931@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.rc2590334931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2595445317
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # The MicroCabal that is installed by `make install` is pregenerated, does not respect MCABAL above, and so is not useable
> +  postInstall = "rm $out/bin/mcabal";
> +
> +  passthru.tests = {
> +    hello-world = callPackage ./test-hello-world.nix { microhs = finalAttrs.finalPackage; };
> +  };
> +
> +  meta = {

I'd prefer this to be done regardless as it's not certain when/if that PR is merged.
