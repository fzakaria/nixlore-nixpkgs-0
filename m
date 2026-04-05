From: "cashmeredev" <cashmeredev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Sun, 05 Apr 2026 19:15:47 +0000
Message-ID: <497076.rc3037244355@nixpkgs.nixlore.dev>
In-Reply-To: <497076.rc2947888328@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.rc2947888328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r3037244355
X-GitHub-Login: cashmeredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sshpiper.nix b/nixos/tests/sshpiper.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      services.sshpiper = {
> +        enable = true;
> +        port = 2222;
> +        logLevel = "debug";
> +
> +        authorizedKeys = [
> +          (builtins.readFile "${clientKeyDir}/id_ed25519.pub")

Fixed, no more builtins.readFile on a derivation. Using snakeOilEd25519PublicKey from ssh-keys.nix now.
