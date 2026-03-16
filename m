From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 16 Mar 2026 22:00:43 +0000
Message-ID: <496325.rc2943200057@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2943200057
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +            environment = optionalAttrs wantsPodman {
> +              DOCKER_HOST = "unix:///run/podman/podman.sock";
> +            };
> +
> +            path = [ pkgs.coreutils ] ++ lib.optionals wantsHost instance.hostPackages;
> +
> +            serviceConfig = {

As per discussion on matrix:
Maybe we should add something like `ExecPaths = lib.optionals wantsHost [ "<working dir>" ];`?

As far as I can tell this is not documented anywhere, but systemd will by default remount home directory of the `DynamicUser`, and will do so with `noexec`, unless said path is inside `ExecPaths`. This is problematic when running on `host`, because trying to execute any binary file that's inside `/var/lib/forgejo-runner` will result in a permission denied.

Another potential approach would be to disable `DynamicUser`, not sure what the security implications are.
