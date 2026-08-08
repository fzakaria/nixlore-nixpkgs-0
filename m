From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:21:35 +0000
Message-ID: <545814.rc3740244687@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740244687
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  command = [
> +    (lib.getExe cfg.package)
> +    "network"
> +    "--disable-auto-update"
> +    "--config-dir=${configDir}"
> +    "--data-dir=${stateDir}"
> +    "--log-dir=${logDir}"

I found when I set this `journalctl` received no logs, which was quite annoying because then I needed sudo to view the logs files in the state dir as we use `DynamicUser=true` (and no filtering, etc). Is that not the behavior others are seeing?
