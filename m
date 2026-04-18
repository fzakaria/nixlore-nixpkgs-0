From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Sat, 18 Apr 2026 16:22:39 +0000
Message-ID: <510895.rc3105469625@nixpkgs.nixlore.dev>
In-Reply-To: <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.patch.f6fd2c8bfaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3105469625
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,159 @@
> [...]
> +        defaultText = literalExpression ''
> +          {
> +            enable = true;
> +            port = 12345;
> +          }
> +        '';
> +        description = "Open the firewall port.";
> +      };

```suggestion
      openFirewall = {
        enable = mkEnableOption "opening `port` in the firewall." // {
          default = true;
        };
        port = mkOption {
          type = types.port;
          default = 12345;
          description = ''
            Port to be opened. Consist with field `tproxy_port` in config file.
          '';
        };
      };
```
