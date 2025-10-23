From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Thu, 23 Oct 2025 11:05:27 +0000
Message-ID: <449945.rc2454746624@nixpkgs.nixlore.dev>
In-Reply-To: <449945.patch.da2060bdc1c9@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev> <449945.patch.da2060bdc1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#discussion_r2454746624
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -136,14 +136,20 @@ let
>              ''
>                # Create a writable qcow2 image using the systemImage as a backing
>                # image.
> +              BACKING_SIZE_MB=$(( $(${qemu}/bin/qemu-img info ${systemImage}/nixos.qcow2 --output=json | ${hostPkgs.jq}/bin/jq -r '."virtual-size"') / 1024 / 1024 ))

```suggestion
              BACKING_SIZE_MB=$(( $(${lib.getExe' qemu "qemu-img"} info ${systemImage}/nixos.qcow2 --output=json | ${lib.getExe hostPkgs.jq} -r '."virtual-size"') / 1024 / 1024 ))
```
