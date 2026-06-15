From: "dcdq" <dcdq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 15 Jun 2026 17:14:34 +0000
Message-ID: <529621.rc3415259268@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3414002735@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3414002735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3415259268
X-GitHub-Login: dcdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +        ];
> +        wantedBy = [
> +          "multi-user.target"
> +        ];
> +        environment = {
> +          HOME = "/var/lib/forgejo-runner/${name}";
> +        }
> +        // optionalAttrs (instance.isDockerRunner && hasPodman) {

I'm trying to remember why I really needed to opt out of the gitea-actions-runner logic for these, but it was not for this exact reason. But something else equally as reasonable, I swear :sweat_smile: I wished at the time that there was an escape hatch provided to just set the flag that is then used further in the module. I think it might come up again. The default heuristic is good subject to your new findings, just need to be able to set these manually if needed by user tbh
