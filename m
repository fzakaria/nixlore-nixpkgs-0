From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wallos: init at 4.9.5
Date: Wed, 17 Jun 2026 22:15:25 +0000
Message-ID: <531454.rc3431784254@nixpkgs.nixlore.dev>
In-Reply-To: <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev> <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454#discussion_r3431784254
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallos.nix b/nixos/modules/services/web-apps/wallos.nix
> @@ -0,0 +1,1015 @@
> [...]
> +      # The Nix store source is read-only; make the runtime copy mutable before
> +      # pruning paths while running without CAP_DAC_OVERRIDE.
> +      chmod -R u+w ${runtimeDir}
> +
> +      # Replace upstream writable paths with links to persistent state.
> +      rm -rf ${runtimeDir}/db
> +      rm -rf ${runtimeDir}/images/uploads/logos
> +      rm -rf ${runtimeDir}/.tmp

Hmm, does the app expect the temp directory to be kept between reboots? Seems like the type of thing that would be expected to be lost.
