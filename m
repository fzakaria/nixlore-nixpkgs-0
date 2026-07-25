From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: Add support for reloading
Date: Sat, 25 Jul 2026 12:21:24 +0000
Message-ID: <545583.rc3650154906@nixpkgs.nixlore.dev>
In-Reply-To: <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev> <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583#discussion_r3650154906
X-GitHub-Login: SuperSandro2000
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

Usually we put config files in directories in etc

```suggestion
            "--config=/etc/routinator/routinator.conf"
```
