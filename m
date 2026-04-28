From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 22:11:06 +0000
Message-ID: <514526.rc3157525352@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3157525352
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    __NV_DISABLE_EXPLICIT_SYNC = "1";
> +    WEBKIT_DISABLE_DMABUF_RENDERER = "1";
> +    DESKTOP_STARTUP_ID = "com.hypixel.HytaleLauncher";
> +  }
> +  // extraEnvironment;
> +  toFlatpakEnvArg = (var: lib.escapeShellArg "--env=${var.name}=${var.value}");
> +in
> +writeShellApplication {

I can't find any other packages directly using `writeShellApplication` at the top-level of a package so I'm not sure how this will interact with things like [https://search.nixos.org/](https://search.nixos.org/) as there is no package version. It might be worth switching to `mkDerivation` if possible, but it installs fine on my system just fine as is.
