From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 11:50:09 +0000
Message-ID: <476020.rc2657583968@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657109311@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657109311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657583968
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +    users = {
> +      groups.${name} = { };
> +      users.${name} = {
> +        description = "Sandhole daemon user";
> +        group = name;
> +        isSystemUser = true;
> +      };
> +    };

To illustrate, here's an example configuration (used for testing):

```nix
let
  certificates-directory = "/var/lib/sandhole/certificates";
in
{
  security.agnos = {
    enable = true;
    temporarilyOpenFirewall = true;
    user = "sandhole";
    generateKeys.enable = true;
    settings = {
      dns_listen_addr = "[::]:53";
      accounts = [
        {
          email = "admin@sandhole.com.br";
          private_key_path = "./letsencrypt_key.pem";
          certificates = [
            {
              domains = [
                "sandhole.com.br"
                "*.sandhole.com.br"
              ];
              fullchain_output_file = "${certificates-directory}/sandhole.com.br/fullchain.pem";
              key_output_file = "${certificates-directory}/sandhole.com.br/privkey.pem";
            }
          ];
        }
      ];
    };
  };
  
  services.sandhole = {
    enable = true;
    openFirewall = true;
    settings = {
      inherit certificates-directory;
      domain = "sandhole.com.br";
    };
  };
}
```

With `DynamicUser=true`, Agnos is unable to write to `/var/lib/sandhole/certificates` (even if the user matches that of Sandhole), and likewise, Sandhole is unable to read directories outside of `/var/lib/sandhole` (due to the dynamic user sandboxing).
