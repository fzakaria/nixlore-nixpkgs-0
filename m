From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: reject unprivileged container runs early (plus docs)
Date: Sun, 18 Oct 2026 20:51:16 +0000
Message-ID: <575323.rc4308682337@nixpkgs.nixlore.dev>
In-Reply-To: <575323.patch.7781ba462178@nixpkgs.nixlore.dev>
References: <575323@nixpkgs.nixlore.dev> <575323.patch.7781ba462178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575323#discussion_r4308682337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
> @@ -51,6 +51,17 @@ See the documentation of the settings
>  [`cgroups`](https://nix.dev/manual/nix/stable/development/experimental-features#xp-feature-cgroups)
>  for more information.
>  
> +Tests using `systemd-nspawn` containers require the test driver to run as root.
> +For sandboxed builds, Nix's `uid-range` feature runs the driver as UID 0 inside
> +a user namespace, so invoking `nix-build` does not require root privileges.

I think this is  alittle misleading since on the average Nix installation you don't need `root` because `nix-build` just talks to a daemon that does the heavy lifting.
