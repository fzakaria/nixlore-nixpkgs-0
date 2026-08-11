From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 21:57:55 +0000
Message-ID: <537820.rc3762013872@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3762013872
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> [...]
> +        StandardInput = "tty";
> +        TTYPath = "/dev/tty${toString cfg.settings.TTY_NUMBER or 1}";
> +        TTYReset = "yes";
> +        TTYVHangup = "yes";
> +        TTYVTDisallocate = true;
> +        KillMode = "process";
> +        IgnoreSIGPIPE = "no";
> +        SendSIGHUP = "yes";

Upstream code suggests that both `/var/log/emptty` and `/var/cache/emptty` is used, let's have systemd create them for us.

```suggestion
        SendSIGHUP = "yes";
        
        LogDirectory = "emptty";
        CacheDirectory = "emptty";
```
