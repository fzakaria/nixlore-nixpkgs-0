From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tabbyapi: init module
Date: Tue, 10 Mar 2026 14:51:39 +0000
Message-ID: <498281.rc2912345632@nixpkgs.nixlore.dev>
In-Reply-To: <498281.patch.7bb012784d73@nixpkgs.nixlore.dev>
References: <498281@nixpkgs.nixlore.dev> <498281.patch.7bb012784d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498281#discussion_r2912345632
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tabbyapi.nix b/nixos/modules/services/web-apps/tabbyapi.nix
> @@ -0,0 +1,222 @@
> [...]
> +                api_servers = lib.mkOption {
> +                  type = lib.types.listOf lib.types.str;
> +                  default = [ "OAI" ];
> +                  description = "Select API servers to enable. Options: OAI, Kobold.";
> +                };
> +              };
> +            };
> +          };

you don't need a submodule of a submodule
```suggestion
           
                host = lib.mkOption {
                  type = lib.types.str;
                  default = "127.0.0.1";
                  description = "The IP to host on. Use 0.0.0.0 to expose on all adapters.";
                };

                port = lib.mkOption {
                  type = lib.types.port;
                  default = 5000;
                  description = "The port to host on.";
                };

                disable_auth = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                  description = "Disable HTTP token authentication. WARNING: Vulnerable if exposed.";
                };

                api_servers = lib.mkOption {
                  type = lib.types.listOf lib.types.str;
                  default = [ "OAI" ];
                  description = "Select API servers to enable. Options: OAI, Kobold.";
                };
              };
          };
```
