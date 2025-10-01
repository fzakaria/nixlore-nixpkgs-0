From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 09:11:37 +0000
Message-ID: <445583.rc2393936278@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2393110450@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2393110450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2393936278
X-GitHub-Login: h7x4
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

I think it's a bit weird to have the other service fail as the expected behaviour, especially with restart on failure enabled.

Setting the options i mentioned above in `serviceConfig` will tell systemd not to run either service when `XDG_SESSION_TYPE` is not set to the expected value.

However, I think it also would be an okay solution to just revert to having a single `ringboard.service` with `script` set to something.like

```nix
''
  if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
    ${lib.optionalString cfg.wayland.enable "exec '${cfg.package}'/bin/ringboard-wayland"}
  else
    ${lib.optionalString cfg.x11.enable "exec '${cfg.package}'/bin/ringboard-x11"}
  fi
''
```

That should make it so that the wayland/x11 package doesn't end up in the nix store unless enabled.
