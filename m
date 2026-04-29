From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Wed, 29 Apr 2026 07:13:53 +0000
Message-ID: <514526.rc3159192685@nixpkgs.nixlore.dev>
In-Reply-To: <514526.rc3157525352@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.rc3157525352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3159192685
X-GitHub-Login: dtomvan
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

Under the hood `writeShellApplication` is just `mkDerivation` with a custom `buildPhase`... hence I can override `derivationArgs`. This feels more elegant to me since otherwise I'd be writing two derivations, one for `writeShellApplication` and then one toplevel `mkDerivation`...
