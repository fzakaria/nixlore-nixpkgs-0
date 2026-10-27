From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Tue, 27 Oct 2026 21:15:01 +0000
Message-ID: <548454.rc4394246050@nixpkgs.nixlore.dev>
In-Reply-To: <548454.patch.682096be7038@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.patch.682096be7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4394246050
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,125 @@
> [...]
> +    systemd.services.omniroute = {
> +      description = "OmniRoute AI gateway";
> +      documentation = [ "https://github.com/diegosouzapw/OmniRoute" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = cfg.settings // {
> +        DATA_DIR = dataDir;
> +      };

Please set `services.omniroute.settings.DATA_DIR = dataDir;`.
This way the module system throws an error if the user tries to override it, with the current way it gets ignored silently.
