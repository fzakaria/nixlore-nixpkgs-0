From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: Add support for reloading
Date: Sat, 25 Jul 2026 12:27:19 +0000
Message-ID: <545583.rc3650161745@nixpkgs.nixlore.dev>
In-Reply-To: <545583.rc3650154906@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev> <545583.rc3650154906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583#discussion_r3650161745
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -137,26 +137,31 @@ in
> [...]
>          Type = "exec";
>          ExecStart = escapeSystemdExecArgs (
>            [
>              (getExe cfg.package)
> -            "--config=${
> -              settingsFormat.generate "routinator.conf" (filterAttrsRecursive (n: v: v != null) cfg.settings)
> -            }"
> +            "--config=/etc/routinator.conf"

Fixed, thank you!
