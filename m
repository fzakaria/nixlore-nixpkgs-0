From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 08:04:39 +0000
Message-ID: <445583.rc2374868786@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2374868786
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,64 @@
> [...]
> +        Environment = "RUST_LOG=trace";
> +        ExecStart = "${pkgs.writeShellScript "ringboard-listener-auto" ''
> +          if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
> +            exec ${cfg.package}/bin/ringboard-wayland
> +          else
> +            exec ${cfg.package}/bin/ringboard-x11
> +          fi
> +        ''}";

```suggestion
      script = ''
        if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
          exec '${cfg.package}'/bin/ringboard-wayland
        else
          exec '${cfg.package}'/bin/ringboard-x11
        fi
      '';
      environment.RUST_LOG = "trace";
      serviceConfig = {
        Type = "exec";
```
