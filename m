From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:52:21 +0000
Message-ID: <589604.rc4627646306@nixpkgs.nixlore.dev>
In-Reply-To: <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev> <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#discussion_r4627646306
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix

```suggestion
  artisan = pkgs.writeShellApplication {
    name = "pelican-artisan";
    runtimeInputs = config.systemd.services.pelican-queue.path;
    runtimeEnv = config.systemd.services.pelican-queue.environment;
    text = ''
      cd ${cfg.stateDir}/www
      exec ${getExe pkgs.sudo} -u ${cfg.user} -E -- ${getExe cfg.phpPackage} artisan "$@"
    '';
  };
```

With the environment changes and the extra packages, should probably change the pelican-artisan script to use those as well.
