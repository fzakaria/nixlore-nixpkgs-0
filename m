From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sun, 19 Jul 2026 19:13:49 +0000
Message-ID: <540077.rc3611190057@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3611190057
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,283 @@
> [...]
> +      // cfg.environment;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;

```suggestion
        WorkingDirectory = cfg.dataDir;
        StateDirectory = "grimmory";
```

suggestion: Adding `StateDirectory=...` will tell systemd to create (/var/lib/grimmory) with the right permissions when the service first starts. For users using the default settings, everything will work out of the box. People who change `cfg.dataDir` and the like will be able to setup their own directories.

I think that this achieves a good in-between solution regarding my previous comment. Users who just have `services.grimmory.enable = true;` will have a smooth experience and users who want to customize directories will be able to still.
