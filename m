From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanshi: 1.8.0 -> 1.9.0, nixos/kanshi: init module
Date: Sun, 15 Mar 2026 20:36:49 +0000
Message-ID: <497540.rc2937317389@nixpkgs.nixlore.dev>
In-Reply-To: <497540.patch.0e715993468a@nixpkgs.nixlore.dev>
References: <497540@nixpkgs.nixlore.dev> <497540.patch.0e715993468a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497540#discussion_r2937317389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/kanshi.nix b/nixos/modules/programs/wayland/kanshi.nix
> @@ -0,0 +1,46 @@
> [...]
> +        PartOf = cfg.systemd.target;
> +        Requires = cfg.systemd.target;
> +        After = cfg.systemd.target;
> +      };
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package}";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
