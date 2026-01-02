From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 09:01:46 +0000
Message-ID: <476020.rc2657096765@nixpkgs.nixlore.dev>
In-Reply-To: <476020.patch.f40bf4bdecb1@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.patch.f40bf4bdecb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657096765
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +        description = "Sandhole - Expose HTTP/SSH/TCP services through SSH port forwarding";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network-online.target" ];
> +        wants = [ "network-online.target" ];
> +        serviceConfig = {
> +          User = name;
> +          Group = name;
> +          ExecStart = "${lib.getExe cfg.package} ${lib.cli.toCommandLineShellGNU { } cfg.settings}";

Cool, I was not aware of that function !
