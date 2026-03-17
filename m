From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Tue, 17 Mar 2026 16:05:13 +0000
Message-ID: <497076.rc2947889840@nixpkgs.nixlore.dev>
In-Reply-To: <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r2947889840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sshpiper.nix b/nixos/tests/sshpiper.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ...
> +}:
> +let
> +  # Generate a keypair at build time for the test client.
> +  clientKeyDir = pkgs.runCommand "sshpiper-test-keys" { nativeBuildInputs = [ pkgs.openssh ]; } ''
> +    mkdir -p $out
> +    ssh-keygen -t ed25519 -f $out/id_ed25519 -N "" -C "test-client"
> +  '';

Please use the snake oil certs
