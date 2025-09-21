From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 17:53:18 +0000
Message-ID: <443122.rc2366327157@nixpkgs.nixlore.dev>
In-Reply-To: <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2366327157
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/build-kernel-module.nix b/pkgs/build-support/kernel/build-kernel-module.nix
> @@ -0,0 +1,35 @@
> [...]
> +      ...
> +    }@args:
> +
> +    {
> +      name = "${pname}-${kernel.version}-${version}";
> +      nativeBuildInputs = nativeBuildInputs ++ kernel.moduleBuildDependencies;
> +
> +      hardeningDisable = hardeningDisable ++ [ "pic" ];

Regardless of whether we make this a hook, disabling pic hardening is at least something that needs a comment explaining it.
