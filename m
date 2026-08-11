From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 20:05:11 +0000
Message-ID: <537820.rc3761312650@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3761312650
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> [...]
> +          serialized to simple key-value pair.
> +          See [emptty configuration documentation](https://github.com/tvrzna/emptty/blob/master/README.md) for available options.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

This assertion is needed for `autoLogin` handling.

```suggestion
  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = dmcfg.autoLogin.enable -> dmcfg.sessionData.autologinSession != null;
        message = ''
          emptty auto-login requires that services.displayManager.defaultSession is set.
        '';
      }
    ];

```

Ref `ly.nix`:

https://github.com/NixOS/nixpkgs/blob/a594892c5421a472ba1c4ff5f77232b66e5090d8/nixos/modules/services/display-managers/ly.nix#L92-L99
