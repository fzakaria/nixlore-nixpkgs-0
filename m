From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 21:26:09 +0000
Message-ID: <448763.rc2442607128@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2442546469@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2442546469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442607128
X-GitHub-Login: pyrox0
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

I'd rather have the warnings so that we can then fix them, you could make a list and I can make a PR to fix all of them(can also use `lib.getExe'` if you want to avoid the warning iirc)
