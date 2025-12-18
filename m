From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:24:04 +0000
Message-ID: <471934.rc2630249844@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630249844
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,173 @@
> [...]
> +      description = ''
> +        The data directory for PeerBanHelper.
> +      '';
> +    };
> +
> +    configDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${cfg.dataDir}/config";

The variable cfg is used in the configDir default value before cfg is fully defined. While this works due to lazy evaluation, it would be clearer and more maintainable to use config.services.peerbanhelper.dataDir instead of ${cfg.dataDir} to avoid potential confusion and follow the pattern used in defaultText.
```suggestion
      default = "${config.services.peerbanhelper.dataDir}/config";
```
