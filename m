From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 12:22:13 +0000
Message-ID: <557740.rc3889349124@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887838047@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887838047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3889349124
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ libadwaita ];
>  
> +  mesonBuildType = "release";

> 2\. It's been broken for quite some time and already present on unstable and stable.

Doesn't seem like broken to me:

```
$ hydra-check keypunch
Build Status for nixpkgs.keypunch.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.keypunch.x86_64-linux
✔  keypunch-6.3  2026-08-27  https://hydra.nixos.org/build/343727013
✔  keypunch-6.3  2026-08-25  https://hydra.nixos.org/build/343327226
✔  keypunch-6.3  2026-08-17  https://hydra.nixos.org/build/341597713
✔  keypunch-6.3  2026-08-10  https://hydra.nixos.org/build/340101293
✔  keypunch-6.3  2026-07-26  https://hydra.nixos.org/build/339316932
✔  keypunch-6.3  2026-07-20  https://hydra.nixos.org/build/338529475
✔  keypunch-6.3  2026-07-19  https://hydra.nixos.org/build/336753735
✔  keypunch-6.3  2026-06-25  https://hydra.nixos.org/build/332801109
✔  keypunch-6.3  2026-06-19  https://hydra.nixos.org/build/329592949
✔  keypunch-6.3  2026-04-24  https://hydra.nixos.org/build/326819523
```

> Seems to have been added with  [`e02a60f`](https://github.com/bragefuglseth/keypunch/commit/e02a60fda70e65deed2805c4f2abd2b485e92e92).

If you'd convince me this `mesonBuildType` was needed even before the version bump, it'd be more correct to set it before the version bump commit, to further convince this was needed regardless of the version bump. See:

- https://github.com/NixOS/nixpkgs/pull/400934
