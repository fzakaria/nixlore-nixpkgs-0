From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 12:09:31 +0000
Message-ID: <558981.rc4015396979@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012566262@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012566262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4015396979
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -21,107 +21,25 @@ let
> [...]
>      hardware.printers = {
> +      cacheProvisioning = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          If enabled, the provisioning of printers and classes will short-circuit
> +          if the configuration has not changed since the last time it was applied.

Yes, please run it unconditionally because that means we don't have to store the hash.
