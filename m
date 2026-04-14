From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 12:17:32 +0000
Message-ID: <506150.rc3079347652@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3079031512@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3079031512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3079347652
X-GitHub-Login: djmaxus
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

I still want this hook on Mac and non-NixOS Linux, as it works unwrapped
