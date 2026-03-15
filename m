From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 15 Mar 2026 12:44:54 +0000
Message-ID: <478109.rc2936695776@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2931414255@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2931414255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2936695776
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -73,6 +62,62 @@ let
>        testModuleArgs.config.extraBaseModules
>      ];
>    };
> +  baseQemuOS = baseOS.extendModules {
> +    modules = [
> +      ../../modules/virtualisation/qemu-vm.nix

This import only applies to QEMU. It's correct that containers are ignoring `virtualisation.memorySize`, but the option doesn't exist there (unless you'd explicitly defined it, of course):

```
       error: The option `containers.c1.virtualisation.memorySize' does not exist. Definition values:
       - In `/home/ma27/Projects/nixpkgs-hack/nixos/tests/nixos-test-driver/containers.nix': 1024
```
