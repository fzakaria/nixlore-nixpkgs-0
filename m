From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Thu, 13 Aug 2026 04:21:09 +0000
Message-ID: <520557.rc3772386437@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3772386437
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,133 @@
> [...]
> +    systemd.services.cardwired = {
> +      description = "Cardwire Daemon";
> +
> +      restartTriggers = [ config.environment.etc."cardwire/cardwire.toml".source ];
> +
> +      after = [
> +        "dbus.service"
> +      ];

Ref `systemd.service(5)` manpage:

```
- Services with Type=dbus set automatically acquire dependencies of type Requires= and After= on dbus.socket
```


```suggestion
```
