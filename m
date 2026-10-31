From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzvm: 1.0.0 -> 1.1.0
Date: Sat, 31 Oct 2026 19:20:47 +0000
Message-ID: <581479.rc4432997957@nixpkgs.nixlore.dev>
In-Reply-To: <581479.patch.34111584b1e8@nixpkgs.nixlore.dev>
References: <581479@nixpkgs.nixlore.dev> <581479.patch.34111584b1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581479#discussion_r4432997957
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
> @@ -124,6 +124,14 @@ When switching an existing QEMU builder over, delete its data disk first (e.g.
>  `sudo rm /var/lib/linux-builder/nixos.qcow2`): the vz builder reuses the file name
>  but writes a raw image, and refuses to misread a genuine qcow2 left behind.
>  
> +The guest runs on demand: it boots on the first connection and keeps it on hold
> +until the guest is ready (usually around ~12s). If there are no connections for
> +10 minutes, the guest is stopped. The data disk is kept across these reboots,
> +even with nix-darwin's `nix.linux-builder.ephemeral`.
> +The `ephemaral` setting wipes the disk only during the launchd service start.

```suggestion
The `ephemeral` setting wipes the disk only during the launchd service start.
```
