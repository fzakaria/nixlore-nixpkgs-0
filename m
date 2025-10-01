From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 10:33:52 +0000
Message-ID: <445583.rc2394123467@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2393110450@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2393110450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2394123467
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,79 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${cfg.waylandPackage}/bin/ringboard-wayland";
> +        Restart = "on-failure";
> +        Slice = "session-ringboard.slice";
> +      };
> +      environment.RUST_LOG = "trace";
> +    };

When I try with:
```nix
      script = ''
        if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
          ${lib.optionalString cfg.wayland.enable "exec '${cfg.wayland.package}'/bin/ringboard-wayland"}
        else
          ${lib.optionalString cfg.x11.enable "exec '${cfg.x11.package}'/bin/ringboard-x11"}
        fi
      '';
 ```
I get:
```
  /nix/store/k0dw90v2jlnbld1gvlg4ghy8ymr597p2-unit-script-ringboard-x11-start/bin/ringboard-x11-start: line 6: syntax error near unexpected token `else'
  /nix/store/k0dw90v2jlnbld1gvlg4ghy8ymr597p2-unit-script-ringboard-x11-start/bin/ringboard-x11-start: line 6: `else'
```
So I ended up with:
```nix
      script = 
        if cfg.x11.enable && cfg.wayland.enable then ''
          if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
            exec '${cfg.wayland.package}'/bin/ringboard-wayland
          else
            exec '${cfg.x11.package}'/bin/ringboard-x11
          fi
        ''
        else if cfg.wayland.enable then ''
          exec '${cfg.wayland.package}'/bin/ringboard-wayland
        ''
        else ''
          exec '${cfg.x11.package}'/bin/ringboard-x11
        '';
```
