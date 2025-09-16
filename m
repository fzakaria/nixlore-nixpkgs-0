From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Tue, 16 Sep 2025 21:04:52 +0000
Message-ID: <442841.rc2353651595@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2353651595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,131 @@
> [...]
> +            "-l ${cfg.logLevel}"
> +            "-i ${cfg.listenAddress}"
> +            "-p ${toString cfg.port}"
> +            "--processes ${toString cfg.processes}"
> +          ]
> +          ++ (lib.optional (cfg.fileDescriptor != null) "-f ${cfg.fileDescriptor}")
> +          ++ (lib.optional (cfg.keyFile != null) "-k ${cfg.keyFile}")
> +          ++ (lib.optional cfg.debug "-d");

```suggestion
          ++ lib.optional (cfg.fileDescriptor != null) "-f ${cfg.fileDescriptor}"
          ++ lib.optional (cfg.keyFile != null) "-k ${cfg.keyFile}"
          ++ lib.optional cfg.debug "-d";
```
