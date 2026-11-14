From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naps2: fix scanner sharing service and add runtime dependency
Date: Sat, 14 Nov 2026 14:06:28 +0000
Message-ID: <587630.rc4573836911@nixpkgs.nixlore.dev>
In-Reply-To: <587630.patch.34b0c7dfb9c8@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev> <587630.patch.34b0c7dfb9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630#discussion_r4573836911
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

```suggestion
];

   postPatch = ''
     substituteInPlace NAPS2.Lib.Gtk/Platform/LinuxServiceManager.cs \
       --replace-fail '{Environment.ProcessPath}' ${placeholder "out"}/bin/naps2
   '';
```
Instead of probing at runtime, we can set the correct path at build time.
