From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 19:59:46 +0000
Message-ID: <560966.rc3952343590@nixpkgs.nixlore.dev>
In-Reply-To: <560966.patch.341dd100a455@nixpkgs.nixlore.dev>
References: <560966@nixpkgs.nixlore.dev> <560966.patch.341dd100a455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560966#discussion_r3952343590
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +  cargoInstallFlags = [
> +    "--path"
> +    "tgrep-cli"
> +  ];
> +
> +  # Most integration tests spawn `tgrep serve` and talk to it over 127.0.0.1 TCP, and the watcher tests rely on FSEvents; neither is available in the darwin sandbox.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Maybe with `__darwinAllowLocalNetworking`?
