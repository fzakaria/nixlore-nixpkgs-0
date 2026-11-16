From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Mon, 16 Nov 2026 14:14:48 +0000
Message-ID: <587630.rc4586836263@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4573836911@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4573836911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4586836263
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

If this new, just commited, approach with "ExecStart=/usr/bin/env naps2 server"  doesnt work for you, I'd go with the feature drop from the UI.

But to my understanding that's resolving those issues that we've discussed.
On the other hand, I dont know whether or not the path of "env" is stable for all (exotic?) systems using nix.
But at least this is improving the problem for most users and not breaking more than the status quo already does.
