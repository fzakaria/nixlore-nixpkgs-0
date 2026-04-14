From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 11:26:32 +0000
Message-ID: <506150.rc3079080385@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3078862302@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3078862302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3079080385
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-env/package.nix b/pkgs/by-name/mp/mpm-env/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = mpmNoHook.meta // {
> +    # Support only Linux platforms for the wrapped binary.
> +    # List not hardcoded in case other Linux/Darwin platforms become supported.
> +    platforms = lib.intersectLists mpmNoHook.meta.platforms lib.platforms.linux;
> +  };

Do fhs envs only work on linux? Am I missing something here?
