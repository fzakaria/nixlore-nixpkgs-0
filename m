From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 07:53:49 +0000
Message-ID: <558981.rc4013292692@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012644319@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012644319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013292692
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -360,84 +278,141 @@ in
> [...]
> +                argsWoDpx = lib.removeAttrs args [
> +                  "d"
> +                  "p"
> +                  "x"
> +                ];
> +              in
> +              "lpadmin ${lib.cli.toCommandLineShellGNU { } argsDpx} ${
> +                lib.cli.toCommandLineShellGNU { } argsWoDpx

These don't work like they used to after #404233 got merged. `lib.cli.toCommandLineShell` requires you to provide an attrset describing your "commandline argument format", whereas the one with the `GNU` suffix is a shorthand where this format comes preprovided. I agree that the output looks a bit ugly, but I also don't think it's worth adding a bunch of boilerplate to fix it here.
