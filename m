From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sun, 14 Jun 2026 00:05:12 +0000
Message-ID: <529621.rc3408785160@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3408785160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,466 @@
> [...]
> +              WorkingDirectory = "/var/lib/forgejo-runner/${name}";
> +
> +              # DynamicUser will try to use id-mapped mounts for exec directories,
> +              # which has the side-effect of setting nosuid and noexec as mount option.
> +              # Users of host runners expect to be able to execute scripts in their
> +              # pipeline, so we override the noexec mount option by setting ExecPaths.
> +              ExecPaths = optionals wantsHost [ "/var/lib/forgejo-runner/${name}" ];
> +              ExecStart = "${lib.getExe cfg.package} daemon --config ${instance.configFile}";

toString [ ]
