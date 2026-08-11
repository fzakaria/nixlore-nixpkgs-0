From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:09:34 +0000
Message-ID: <545183.rc3757399466@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757399466
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pumpkin-mc.nix b/nixos/tests/pumpkin-mc.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  containers.machine = {
> +    environment.systemPackages = [ pkgs.mcrcon ];
> +
> +    services.pumpkin-mc = {
> +      enable = true;
> +      rcon.port = rcon-port;
> +      rcon.passwordFile = pkgs.writeText "pumpkin-mc-rcon-password" rcon-pass;

This secret file is world readable. Like I mention in the `LoadCredential` comment in the main package if this was only readable by root or a specific user the dynamic user of the service wouldn't be able to read the file.
