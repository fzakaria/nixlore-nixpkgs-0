From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 07:26:43 +0000
Message-ID: <558981.rc4013075947@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012566262@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012566262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013075947
X-GitHub-Login: h7x4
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

I am unsure of what setups people have and how long it takes. I half-assumed that the reason it was split into a separate unit in the first place was to not have to run the same code over and over again, despite being idempotent. I didn't measure anything though, just left this option here to be on the safe side.

Do you think it might be reasonable to unconditionally run the commands on each startup (or alternatively unconditionally do the config hash check)?
