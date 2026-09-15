From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 15 Sep 2026 06:30:52 +0000
Message-ID: <524127.rc4012654291@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r4012654291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +129,72 @@ in
> [...]
> +            location = mkOption {
> +              type = nullOr str;
> +              description = "Optional human-readable location";
> +              example = "Workroom";
> +            };
> +            printers = mkOption {
> +              type = listOf str;
> +              default = [ ];

... could be as easy as
```suggestion
              type = nonEmptyListOf str;
```
