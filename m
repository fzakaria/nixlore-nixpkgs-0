From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 16:50:51 +0000
Message-ID: <587630.rc4574738794@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4573836911@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4573836911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4574738794
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -27,6 +28,7 @@ buildDotnetModule rec {
>    patches = [
>      ./01-donate-button.patch
>      ./02-button-dpi.patch
> +    ./03-service-exec-path.patch
>    ];

> Because naps creates a systemd user service that would stick to the old derivations path.

That is a good point. This is one of the reasons that we do not put the store path in desktop files.

> That said, I think we would need to use /run/current-system/sw/bin/naps2 - dont we?

Not necessarily, that is where packages that are installed via `environment.systemPackages` go, but there is no guarantee that that is how `NAPS2` will be installed.

For example, it could be installed via `users.users.<name>.packages`, then it will be installed at `/etc/profiles/per-user/<name>/bin`. Both symlink back to the package in `/nix/store`.

I cannot think of a way to cleanly implement the systemd user service on NixOS, in the form whereby it is created on the fly by NAPS2 at runtime.

However, looking at the definition of the service, all that it does is invoke `naps2 server` automatically. This could be achieved using xdg-autostart and a server specific desktop file. Alternatively, a small NixOS module could achieve this.
