From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 07:38:40 +0000
Message-ID: <558981.rc4013172660@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012558779@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012558779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013172660
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -360,84 +278,141 @@ in
> [...]
> +              in
> +              "lpadmin ${lib.cli.toCommandLineShellGNU { } argsDpx} ${
> +                lib.cli.toCommandLineShellGNU { } argsWoDpx
> +              }";
>  
> -            #### ENABLING CLASSES ####
> -            ${enables}
> +            postExecScript = pkgs.writeShellApplication {

Maybe I could rename this a bit less confusingly, but this is in the middle of the let-block for `ExecStartPost`. I was initially planning a followup PR to have this script be patched with credentials before being invoked, but I suppose I could make it read secrets from within the script and flatten the entire thing to use `postStart`.
