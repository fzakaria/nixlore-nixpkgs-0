From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:31 +0000
Message-ID: <517564.rc3199449281@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449281
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath runtimePrograms}
> +      ''}
> +    )
> +
> +    glibPostInstallHook
> +    gappsWrapperArgsHook
> +    wrapGAppsHook
> +  '';

`glib-networking` is only included in `runtimeLibs` (LD_LIBRARY_PATH), but wrapGAppsHook discovers GIO modules via build inputs to populate `GIO_EXTRA_MODULES`. With the current setup, the wrapped launcher may still hit "TLS support is not available" at runtime. Add `glib-networking` (and any other needed GIO module providers) to `buildInputs` so the wrapper exports the correct module paths.
