From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Fri, 09 Jan 2026 15:07:13 +0000
Message-ID: <475237.rc2676541155@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#discussion_r2676541155
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/redox-os/relibc/default.nix b/pkgs/os-specific/redox-os/relibc/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # error: Usage of `RUSTC_WORKSPACE_WRAPPER` requires `-Z unstable-options`
> +  auditable = false;
> +
> +  doCheck = false;
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    patchShebangs --build renamesyms.sh stripcore.sh

This should be done in `postPatch` instead, as setting `patchPhase` means the `patches` attribute won't be applied (although none are set here in the pcakage right now, they could be set through `overrideAttrs`)
