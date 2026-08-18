From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 17:56:43 +0000
Message-ID: <456521.rc3806597034@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3806111041@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3806111041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806597034
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,427 @@
> [...]
> +      description = "Group to run Wings as";
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the Wings API and SFTP ports in the firewall";
> +    };

Do you mean this?

```suggestion
    openFirewall = {
      api = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether to open the Wings API and SFTP ports in the firewall";
      };
      
      sftp = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether to open the Wings API and SFTP ports in the firewall";
      };
   };
```

I'd feel like this is kinda useless, if users need a custom setup, they can rather open the port manually via `networking.allowedTCPPorts`
