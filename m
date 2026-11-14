From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 17:00:21 +0000
Message-ID: <587630.rc4574771493@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4573836911@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4573836911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4574771493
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

Motivation for the patch is to drop the crash notification i am getting. I don't even use the feature, and yes I don't run into the issue as long as I don't check the box. Not sure why I still want to make that patch :)

Can we do one if these?
1. Patch naps to disable the checkbox in the gui alltogether? Since it doesn't work anyway. 
But also add a nixos module to enable the service.
2. Patch it to make the path lookup inside of the systemd unit. Is something like "which naps2" good enough?

Thank you
