From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:22:23 +0000
Message-ID: <548899.rc3908093817@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908093817
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/loops-server.nix b/nixos/modules/services/web-apps/loops-server.nix
> @@ -0,0 +1,516 @@
> [...]
> +        DB_PORT = 0;
> +      })
> +    ];
> +
> +    systemd.tmpfiles.rules = [
> +      "L+ /run/loops-server - - - - ${cfg.dataDir}"
> +      "d ${cfg.dataDir}/cache 0755 loops loops -"
> +      "d ${cfg.dataDir}/storage 0755 loops loops -"

```suggestion
      "d ${cfg.dataDir}/cache 0755 ${cfg.user} ${cfg.group} -"
      "d ${cfg.dataDir}/storage 0755 ${cfg.user} ${cfg.group} -"
```
