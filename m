From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 04:38:43 +0000
Message-ID: <509954.rc3315371446@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3315371446
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,128 @@
> [...]
> +      services.unpackerr = {
> +        description = "Unpackerr - archive extraction daemon";
> +        wants = [ "network.target" ];
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ configFile ];
> +        serviceConfig = {
> +          Type = "simple";

This is already the default and can be dropped. But even better is to replace with `Type=exec`, as is [recommended by systemd upstream](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type=)
```suggestion
          Type = "exec";
```
