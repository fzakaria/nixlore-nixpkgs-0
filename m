From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 13:02:28 +0000
Message-ID: <540077.rc3740714472@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3740714472
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,284 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = "grimmory";

If we want to support having the grimmory `dataDir` to be in a different location (otherwise the option is pointless), then we should do something like:

```suggestion
        WorkingDirectory = cfg.dataDir;
        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/grimmory") "grimmory";
```
