From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Thu, 29 Oct 2026 05:42:56 +0000
Message-ID: <570679.rc4409079287@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4408055482@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4408055482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4409079287
X-GitHub-Login: TheRealGramdalf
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

It looks like functions aren't compatible with `runuser` - trying to do so gave me `permission denied` errors: https://stackoverflow.com/questions/72115359/how-to-run-different-functions-with-different-users-inside-bash-script#comment127421085_72115359

My best guess alternative is to have a second `writeShellScriptBin` in place of `cfg.package` which contains all the env loading. Kind of hacky, but it should work. Any other ideas?
