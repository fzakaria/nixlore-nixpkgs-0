From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 19:25:32 +0000
Message-ID: <540530.c5108725794@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#issuecomment-5108725794
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Range-diff
```RangeDiff
1:  a65fadb0793d ! 1:  2922e0149514 nixos/noctalia-greeter: init
    @@ nixos/modules/programs/noctalia-greeter.nix (new)
     +    ;
     +
     +  inherit (lib.types)
    ++    nullOr
     +    str
     +    ;
     +in
    @@ nixos/modules/programs/noctalia-greeter.nix (new)
     +        }
     +      '';
     +    };
    ++
    ++    iconTheme = {
    ++      package = mkPackageOption pkgs "icon theme" {
    ++        nullable = true;
    ++        default = null;
    ++      };
    ++
    ++      name = mkOption {
    ++        type = nullOr str;
    ++        default = "Adwaita";
    ++        description = ''
    ++          Name of the icon theme to use for regreet.
    ++        '';
    ++      };
    ++    };
     +  };
     +
     +  config =
    @@ nixos/modules/programs/noctalia-greeter.nix (new)
     +        }
     +      ];
     +
    ++      programs.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
    ++        theme = mkDefault cfg.cursorTheme.name;
    ++        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
    ++      };
    ++
     +      environment.systemPackages = [ cfg.package ];
     +
     +      systemd.tmpfiles.settings."10-noctalia-greeter" = {
```
