From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 15:36:16 +0000
Message-ID: <587630.rc4574353899@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4573836911@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4573836911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4574353899
X-GitHub-Login: vacy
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

Unfortunately not. Because naps creates a systemd user service that would stick to the old derivations path.
Mmmh just coming to mind, both solutions put an absolute path to the wrapper in the nix store which is prone to change.
No matter my approach or yours to set the path at build time. 

```
 systemctl cat naps2-sharing-server.service --user
# /home/user/.config/systemd/user/naps2-sharing-server.service
[Unit]
Description=NAPS2 Scanner Sharing Server

[Service]
Type=simple
Restart=always
RestartSec=1
ExecStart=/nix/store/5fmdv5hyxgfzw2wsx7z02fvh4rpzqd54-naps2-8.6.0/bin/naps2 server
KillMode=process

[Install]
WantedBy=default.target
``

That said, I think we would need to use /run/current-system/sw/bin/naps2 - dont we?
