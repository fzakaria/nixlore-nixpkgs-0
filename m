From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Tue, 21 Apr 2026 18:32:55 +0000
Message-ID: <469020.c4290914143@nixpkgs.nixlore.dev>
In-Reply-To: <469020@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#issuecomment-4290914143
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the state of the art when it comes to typed "`settings`"-style options is to use a submodule with the right `freeformType`. (See [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).)

For the `ly` module, this might look something like
```nix
let
  # ...
  cfgFile = iniFmt.generate "config.ini" {
    globalSection = cfg.settings;
  };
in

{
  options = {
    services.displayManager.ly = {
      # ...
      settings = mkOption {
        type = lib.types.submodule {

          # magic that allows users to define undeclared options
          freeformType = lib.types.attrsOf iniFmt.lib.types.atom;

          options = {
            # commonly used options to render in the NixOS manual
            # and options we want to type check go here

            # ...

            animation = mkOption {
              type = lib.types.str;
              default = "none";
              example = "doom";
              description = "The active animation.";
            };

            clock = mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              example = "%c";
              description = ''
                Format string for clock in top right corner (see strftime specification).
                If null, the clock won't be shown.
              '';
            };

            custom_sessions = mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              example = "/etc/ly/custom-sessions";
              description = ''
                Custom sessions directory.
                You can specify multiple directories,
                e.g. /etc/ly/custom-sessions:/run/current-system/sw/share/ly/custom-sessions
              '';
            };

            lang = mkOption {
              type = lib.types.str
              default = "en";
              description = ''
                Active language.
                Available languages can be found in https://codeberg.org/fairyglade/ly/src/branch/master/res/lang.
              '';
            };

            save = mkOption {
              type = lib.types.bool;
              default = true;
              description = "Save the current desktop and login as defaults, and load them on startup";
            };
          };

          # Set these here so users get eval errors if they change them.
          # We don't need to declare all of them above, e.g. it doesn't make sense to include
          # `shutdown_cmd`, `term_reset_cmd` or `waylandsessions` in the NixOS manual.
          config = {
            path = "/run/current-system/sw/bin";
            restart_cmd = "/run/current-system/systemd/bin/systemctl reboot";
            service_name = "ly";
            setup_cmd = dmcfg.sessionData.wrapper;
            shutdown_cmd = "/run/current-system/systemd/bin/systemctl poweroff";
            term_reset_cmd = "${pkgs.ncurses}/bin/tput reset";
            term_restore_cursor_cmd = "${pkgs.ncurses}/bin/tput cnorm";
            tty = 1;
            waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
            xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
          }
          // optionalAttrs xcfg.enable {
            xauth_cmd = "${pkgs.xorg.xauth}/bin/xauth";
            x_cmd = xserverWrapper;
          }
          // optionalAttrs dmcfg.autoLogin.enable {
            auto_login_service = "ly-autologin";
            auto_login_session = dmcfg.sessionData.autologinSession;
            auto_login_user = dmcfg.autoLogin.user;
          };
        };

        default = { };

        # example = ...

        description = ''
          Configuration for ly. Check https://codeberg.org/fairyglade/ly/src/branch/master/res/config.ini
          for available options and their behaviour.
        '';
      };
    };
  };

  config = {
    # ...
  };
}
```

Also (and I understand this might be annoying to hear after going through the trouble of writing declarations for all of the options 🥲) as explained in [RFC 42 part 2](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count), it is not always desirable to declare *every* possible option accepted by the program.

For example, it makes module maintenance more cumbersome, as maintainers have to keep up with new settings getting introduced upstream and existing settings changing/getting deprecated.

Instead, it is more worthwhile to declare options users are likely to use and options where we want to perform additional type checking.
