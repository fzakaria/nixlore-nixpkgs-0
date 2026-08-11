From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:25:52 +0000
Message-ID: <520557.rc3762454453@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762454453
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      }
> +  '';
> +
> +  passthru.tests.cardwire = nixosTests.cardwire;
> +
> +  meta = {
> +    description = "GPU manager for laptop and workstation";
> +    platforms = [ "x86_64-linux" ];

[This looks like it technically should support `aarch64-linux` as well](https://github.com/OpenGamingCollective/cardwire/blob/55f45a28257796282a2a0a6510767b57e465a722/flake.nix#L16-L19). Do you mind adding it to the `platforms` list? If it doesn't build, you can set `broken = stdenv.hostPlatform.isAarch64`
