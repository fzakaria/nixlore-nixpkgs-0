From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Thu, 29 Oct 2026 02:17:02 +0000
Message-ID: <570679.rc4408055482@nixpkgs.nixlore.dev>
In-Reply-To: <570679.patch.40abf336ba85@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.patch.40abf336ba85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4408055482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -58,26 +58,38 @@ let
> [...]
> +              user = cfg.user;
> +              group = cfg.group;
> +              supp-group = if enableRedis then redisServer.group else null;
> +            }
> +          } -- ${lib.getExe cfg.package} "$@";;
> +        "${cfg.user}")
> +          exec ${lib.getExe cfg.package} "$@";;
> +        *)

We need to do the root user check earlier:

```
 ➜ paperless-manage
/run/current-system/sw/bin/paperless-manage: line 46: /run/secrets/rendered/paperless/environment: Permission denied
/run/current-system/sw/bin/paperless-manage: line 52: cd: /var/lib/paperless: Permission denied
/run/current-system/sw/bin/paperless-manage: line 61: root: command not found
/run/current-system/sw/bin/paperless-manage: line 61: paperless: command not found
Aborting, paperless-manage must be run as  or user !
usage: sudo -h | -K | -k | -V
usage: sudo -v [-ABkNnS] [-g group] [-h host] [-p prompt] [-u user]
usage: sudo -l [-ABkNnS] [-g group] [-h host] [-p prompt] [-U user]
            [-u user] [command [arg ...]]
usage: sudo [-ABbEHkNnPS] [-C num] [-D directory]
            [-g group] [-h host] [-p prompt] [-R directory] [-T timeout]
            [-u user] [VAR=value] [-i | -s] [command [arg ...]]
usage: sudo -e [-ABkNnS] [-C num] [-D directory]
            [-g group] [-h host] [-p prompt] [-R directory] [-T timeout]
            [-u user] file ...
You may wish to rerun this with
```
