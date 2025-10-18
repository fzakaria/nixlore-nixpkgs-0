From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 21:52:21 +0000
Message-ID: <448763.rc2442614819@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2442546469@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2442546469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442614819
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -91,12 +91,12 @@ in
> [...]
>        description = "Stackdriver Logging journal forwarder";
> -      script = "${pkgs.journaldriver}/bin/journaldriver";
>        wants = [ "network-online.target" ];
>        after = [ "network-online.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
>        serviceConfig = {
> +        ExecStart = "${pkgs.journaldriver}/bin/journaldriver";

I've gone through about 9 of them.

The point I was trying to make is that it's a bit painstaking to check the meta tag of every package one by one in the repl. Running `nix eval` won't provide me the warnings either, because the `lib.getExe` invocation remains unevaled behind `mkIf cfg.enable` in every module that does not have a nixos test. Worst case is that I accidentally `lib.getExe` a package without `mainProgram`, and the downstream users would get the warnings about missing `mainProgram`.

I imagine it would be possible to script such a treewide with a script that automatically checks for `meta.mainProgram`, and does a big find-replace. But it's not really in the scope of this PR, nor is it relevant for this PR's intended effect.
