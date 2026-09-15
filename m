From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 06:29:29 +0000
Message-ID: <558981.rc4012644319@nixpkgs.nixlore.dev>
In-Reply-To: <558981.patch.85e3dd1d485a@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.patch.85e3dd1d485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4012644319
X-GitHub-Login: dotlambda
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

I think

```suggestion
              "lpadmin ${lib.cli.toCommandLineShell { } argsDpx} ${
                lib.cli.toCommandLineShell { } argsWoDpx
```
would make the script more readable.
