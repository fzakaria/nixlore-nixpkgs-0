From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 24 Sep 2026 10:03:28 +0000
Message-ID: <552103.rc4092325279@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4084230128@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4084230128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4092325279
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +      };
> +    };
> +
> +    # Make admin commands available in the shell
> +    environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
> +
> +    networking.firewall =
> +      lib.mkIf (cfg.openFirewall && (builtins.hasAttr "listener" cfg.settings.server))

I mean the networking.firewall part fetches the port list, which should be opened by `stalwart.openFirewall = true;` from the old listener syntax:

```
stalwart= { # old version!
  [...]
  settings = {
    server = {
      hostname = "mx1.example.org";
      tls = {
        enable = true;
        implicit = true;
      };
      listener = {
        smtp = {
          protocol = "smtp";
          bind = "[::]:25";
        };
        submissions = {
          bind = "[::]:465";
          protocol = "smtp";
          tls.implicit = true;
        };
        imaps = {
          bind = "[::]:993";
          protocol = "imap";
          tls.implicit = true;
        };
        jmap = {
          bind = "[::]:8080";
          url = "https://mail.example.org";
          protocol = "http";
        };
        management = {
          bind = [ "127.0.0.1:8080" ];
          protocol = "http";
        };
      };
    };
[...]
``` 

the logic needs to get updated that it will also collect the ports from the new provisioning syntax
