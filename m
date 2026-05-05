From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passless: init at 0.11.2
Date: Tue, 05 May 2026 16:08:48 +0000
Message-ID: <516879.rc3189910762@nixpkgs.nixlore.dev>
In-Reply-To: <516879.patch.71e8d361473a@nixpkgs.nixlore.dev>
References: <516879@nixpkgs.nixlore.dev> <516879.patch.71e8d361473a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516879#discussion_r3189910762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/passless.nix b/nixos/modules/programs/passless.nix
> @@ -0,0 +1,74 @@
> [...]
> +      documentation = [ "https://github.com/pando85/passless" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "default.target" ];
> +      path = with pkgs; [ gnupg ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe pkgs.passless} --config-path ${settingsFile}";

We should add and use a package option
