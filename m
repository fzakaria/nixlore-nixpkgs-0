From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 17:50:27 +0000
Message-ID: <587630.rc4574941098@nixpkgs.nixlore.dev>
In-Reply-To: <587630.rc4573836911@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.rc4573836911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4574941098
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

> Can we do one if these?
> 
>     1. Patch naps to disable the checkbox in the gui alltogether? Since it doesn't work anyway.
Yes. This should achieve that. Upstream also has a `settings.xml` but that only lets you disable scanner sharing wholesale.
```nix
   postPatch = ''
     substituteInPlace NAPS2.Lib/EtoForms/Ui/ScannerSharingForm.cs \
       --replace-fail '_osServiceManager.CanRegister ? _shareAsService : C.None(),' 'C.None(),'
   '';
```
>        But also add a nixos module to enable the service.
It could be done.
>     2. Patch it to make the path lookup inside of the systemd unit. Is something like "which naps2" good enough?
This won't work because the systemd unit does not share the same path as the user.
