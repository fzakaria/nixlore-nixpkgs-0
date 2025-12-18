From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 16:05:15 +0000
Message-ID: <471934.rc2631677121@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2631677121
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,160 @@
> [...]
> +      defaultText = lib.literalExpression ''"%S/peerbanhelper"'';
> +      description = "The data directory for PeerBanHelper.";
> +    };
> +
> +    configDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${cfg.dataDir}/config";
> +      defaultText = lib.literalExpression ''"''${config.services.peerbanhelper.dataDir}/config"'';

The default value for `configDir` uses string interpolation with `cfg.dataDir`, which defaults to the systemd specifier `"%S/peerbanhelper"`. This results in `configDir` being set to `"%S/peerbanhelper/config"`, which mixes systemd specifiers with path concatenation. This is likely not the intended behavior. Consider either:

1. Using a separate systemd specifier for configDir (though none exists for config directories)
2. Setting configDir to a subdirectory within the state directory using the environment variable in the systemd service instead
3. Using an absolute path like `"%S/peerbanhelper"` for configDir as well and making it independently configurable
```suggestion
      default = "%S/peerbanhelper/config";
      defaultText = lib.literalExpression ''"%S/peerbanhelper/config"'';
```
