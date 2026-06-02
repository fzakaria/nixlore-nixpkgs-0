From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 15:11:15 +0000
Message-ID: <526873.rc3342294113@nixpkgs.nixlore.dev>
In-Reply-To: <526873.rc3338045921@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.rc3338045921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3342294113
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -94,7 +94,16 @@ let
> [...]
> +            {
> +              virtual-root = cfg.nginx.location;
> +              css = "${stripLocation cfg}/cgit.css";
> +              favicon = "${stripLocation cfg}/favicon.ico";
> +              js = "${stripLocation cfg}/cgit.js";
> +              logo = "${stripLocation cfg}/cgit.png";
> +            }
> +            // cfg.settings

How do you do an intersection of types?
* ```nix
  lib.types.attrsOf repeatedSettingType
  ```
* ```nix
  {
    css = lib.mkOption {
      type = repeatedSettingType;
      default = "/cgit.css";
    };
    # ...
  }
  ```
