From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Tue, 05 May 2026 20:21:19 +0000
Message-ID: <503456.rc3191331441@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142500010@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142500010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3191331441
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-loader
> +  ];
> +
> +  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";

My apologies, I described the issue wrongly. This was not added because of a compilation issue, but instead to solve an issue with dynamic library loading in SteamVR. Without these parameters, the Vulkan Loader fails with `libsteamvr_linux_fixes.so: cannot enable executable stack as shared object requires: Invalid argument`
