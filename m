From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.4 -> 4.2.3
Date: Fri, 09 Oct 2026 23:59:50 +0000
Message-ID: <572279.rc4235509083@nixpkgs.nixlore.dev>
In-Reply-To: <572279.rc4235234458@nixpkgs.nixlore.dev>
References: <572279@nixpkgs.nixlore.dev> <572279.rc4235234458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572279#discussion_r4235509083
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -1,41 +1,79 @@
> [...]
> +    "--skip"
> +    "cases::intercept_posix::execvp_interception"
> +    "--skip"
> +    "cases::intercept_posix::execvpe_interception"
> +    "--skip"
> +    "cases::intercept_posix::posix_spawnp_interception"
> +
> +    # sandbox /bin/sh is static busybox, LD_PRELOAD can't see its children

But actually I tested bear 4.1.4 and 4.2.2 on AOSP HAL building and it works fine with standard nixos environment, so I think this PR could be considered as a good argument for fixing bear tests for 4.2.3+ versions

Current 4.0.4 version has a regression (https://github.com/rizsotto/Bear/issues/678) which breaks compile_commands.json when AOSP soong uses prebuilt toolchains from `prebuilts/gcc/linux-x86/bin/...`, that's why I decided to update this package here
