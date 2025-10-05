From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:35:40 +0000
Message-ID: <438210.rc2404269686@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404269686
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/upmpdcli.nix b/nixos/modules/services/audio/upmpdcli.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +      configuration = mkOption {
> +        type = types.attrsOf types.unspecified;
> +        default = defaultConf;
> +        description = ''
> +          Key-value pairs that convey parameters about the configuration
> +        '';
> +      };

This is not really a good way of doing it, because the moment you set `configuration.xyz = "whatever";`, the rest of the defaults will not be included.

How about using freeformAttrs with defaults? (consider adding `format = pkgs.formats.keyValue { };` to the let block up top, then you can use `format.generate` to create the config file as well)

```suggestion
      configuration = mkOption {
        description = ''
          Key-value pairs that convey parameters about the configuration
        '';
        default = { };
        type = types.submodule {
          freeformType = (pkgs.formats.keyValue { }).type;
          options = {
            upnpip = mkOption {
              type = types.str;
              default = "127.0.0.1";
              example = "0.0.0.0";
              description = "The address listening for incoming UPnP connections.";
            };
            
            upnpport = mkOption {
              type = types.port;
              default = 49152;
              description = "The port listening for incoming UPnP connections.";
            };
            
            ...
          };
        };
      };
```
