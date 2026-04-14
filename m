From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 11:16:41 +0000
Message-ID: <506150.rc3079031512@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3079031512
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  # NOTE: if I add `versionCheckHook` unconditionally, it will block the build on NixOS.
> +  # And so it will block the `mpm-env` build.
> +  # So, I additionally added a package test that runs separately from the build.
> +  doInstallCheck = stdenvNoCC.hostPlatform.isDarwin || doVersionCheckHook;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

You can just put this in the wrapper. Also `doVersionCheckHook` isn't needed since one can just `overrideAttrs` `doInstallCheck`.
