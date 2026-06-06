From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Sat, 06 Jun 2026 04:48:49 +0000
Message-ID: <517991.rc3366665156@nixpkgs.nixlore.dev>
In-Reply-To: <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3366665156
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
> @@ -0,0 +1,253 @@
> [...]
> +    assertions = [
> +      {
> +        assertion =
> +          config.boot.supportedFilesystems.zfs or config.boot.initrd.supportedFilesystems.zfs or false;
> +        message = "ZFS filesystem support needs to be enabled for boot.initrd.tzpfms to work";
> +      }
> +      {
> +        assertion = config.boot.initrd.systemd.enable;

```suggestion
        assertion = initrdPools != {} -> config.boot.initrd.systemd.enable;
```

(not that it matters much; scripted stage 1 will go away before long)
