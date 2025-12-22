From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: allow passt-based networking
Date: Mon, 22 Dec 2025 11:07:30 +0000
Message-ID: <473249.rc2639516161@nixpkgs.nixlore.dev>
In-Reply-To: <473249@nixpkgs.nixlore.dev>
References: <473249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473249#discussion_r2639516161
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -552,6 +552,7 @@ in
>        path = [
>          cfg.qemu.package
>          pkgs.netcat
> +        pkgs.passt


Withouth this, `virt-install` (`virsh` actually) will fail with:
```
vm-test-run-libvirtd> virthost # ERROR    Cannot find 'passt' in path: No such file or directory
vm-test-run-libvirtd> virthost # Domain installation does not appear to have been successful.
```
