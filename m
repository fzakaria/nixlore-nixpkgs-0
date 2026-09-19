From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renderdoc: Init module
Date: Sat, 19 Sep 2026 13:21:51 +0000
Message-ID: <562582.rc4053298113@nixpkgs.nixlore.dev>
In-Reply-To: <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev> <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582#discussion_r4053298113
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/renderdoc.nix b/nixos/modules/programs/renderdoc.nix
> @@ -0,0 +1,56 @@
> [...]
> +      assert lib.assertMsg (cfg.package ? passthru.vulkanLayers) ''
> +        programs.renderdoc.package (${cfg.package.name or "renderdoc"}) does not
> +        expose `passthru.vulkanLayers`, which is required to install the Vulkan
> +        implicit layer manifest(s) to /etc/vulkan/implicit_layer.d.
> +        Either use the upstream `renderdoc` package, add
> +        `passthru.vulkanLayers` to your override, or set
> +        `programs.renderdoc.installVulkanLayer = false;`.
> +      '';

this is an assertion than can possibly fire and halt eval in a silly setup like `enable=false; program=null;`, if i understand correctly. This is because nixos attributes are evaluated eagerly. This is why nixos has the `assertions = [];` system, please use it instead.
