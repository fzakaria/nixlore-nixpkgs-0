From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 20:00:55 +0000
Message-ID: <448763.rc2442576515@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2442546469@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2442546469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442576515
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

I'll do some of these at least, but I'd rather try to avoid eval warnings about missing `mainProgram`s that doesn't show up until you enable the modules.
