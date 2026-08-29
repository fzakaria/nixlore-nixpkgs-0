From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Sat, 29 Aug 2026 13:17:53 +0000
Message-ID: <549249.rc3886677085@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3861982911@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3861982911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3886677085
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/qauld.nix b/nixos/modules/services/networking/qauld.nix
> @@ -0,0 +1,122 @@
> [...]
> +          ]
> +          ++ lib.optionals (cfg.name != null) [
> +            "--name"
> +            cfg.name
> +          ]
> +        );
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/qauld") "qauld";

what i mean is even if dataDir is set and passed to StateDirectory it will be ignored

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?#RuntimeDirectory=

> The specified directory names must be relative
