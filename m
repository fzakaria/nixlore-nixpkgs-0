From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 13 Mar 2026 14:06:37 +0000
Message-ID: <478109.rc2931414255@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2931414255
X-GitHub-Login: KiaraGrouwstra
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

just to confirm, given i don't see much about running interactively in the diff, imported options here like `virtualisation.memorySize` would no longer have relevance for `containers` (which reject their presence) even on interactive runs, right?
