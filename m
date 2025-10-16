From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastnetmon_web_api systemd service
Date: Thu, 16 Oct 2025 13:04:04 +0000
Message-ID: <452563.rc2435835903@nixpkgs.nixlore.dev>
In-Reply-To: <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev> <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563#discussion_r2435835903
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -170,6 +172,31 @@ in
> [...]
> +          HTTP_API_MODE = "on";
> +          API_HOST = "127.0.0.1";
> +        };
> +      };
> +
> +      systemd.tmpfiles.rules = lib.mkIf cfg.enableWebApi [
> +        "d /var/log/fastnetmon 0755 root root"
> +      ];

Just confirming logs *should* be readable for everyone?

```suggestion

          Restart = "on-failure";
          RestartSec = "5s";
          
          LogDirectory = "fastnetmon";
          LogDirectoryMode = "0755";
        };
        environment = {
          HTTP_API_MODE = "on";
          API_HOST = "127.0.0.1";
        };
      };
```
