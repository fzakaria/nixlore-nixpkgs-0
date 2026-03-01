From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-capture: init at 1.3.2
Date: Sun, 01 Mar 2026 09:44:20 +0000
Message-ID: <493358.rc2868727245@nixpkgs.nixlore.dev>
In-Reply-To: <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev> <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358#discussion_r2868727245
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/checkmate-capture.nix b/nixos/modules/services/monitoring/checkmate-capture.nix
> @@ -0,0 +1,113 @@
> [...]
> +      };
> +      serviceConfig = {
> +        LoadCredential = [ "API_SECRET:${cfg.apiSecretFile}" ];
> +        PrivateDevices = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "full";
> +        ProtectHome = "read-only";
> +        NoNewPrivileges = true;

```suggestion
```

[Not needed for dynamic user](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=)

All of these have implied defaults
