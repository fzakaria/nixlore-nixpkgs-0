From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Thu, 09 Oct 2025 03:56:56 +0000
Message-ID: <442841.rc2415505701@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2415505701
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,131 @@
> [...]
> +            "--processes ${toString cfg.processes}"
> +          ]
> +          ++ lib.optional (cfg.fileDescriptor != null) "-f ${cfg.fileDescriptor}"
> +          ++ lib.optional (cfg.keyFile != null) "-k ${cfg.keyFile}"
> +          ++ lib.optional cfg.debug "-d";
> +        in
> +        {
> +          ExecStart = ''${lib.getExe cfg.package} ${lib.concatStringsSep " " startOptions}'';

Not really necessary, but you'll get both proper shell escaping and less stuff here if you use `lib.cli.toGNUCommandLineShell`

```suggestion
          
          startOptions = lib.cli.toGNUCommandLineShell { } {
            c = configFile;
            l = cfg.logLevel;
            i = cfg.listenAddress;
            p = cfg.port;
            f = cfg.fileDescriptor;
            k = cfg.keyFile;
            d = cfg.debug;
            processes = cfg.processes;
          };
        in
        {
          ExecStart = ''${lib.getExe cfg.package} ${startOptions}'';
```
