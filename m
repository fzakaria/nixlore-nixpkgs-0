From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Wed, 08 Apr 2026 05:59:15 +0000
Message-ID: <502320.rc3049451890@nixpkgs.nixlore.dev>
In-Reply-To: <502320.rc3049426638@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.rc3049426638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r3049451890
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +      rm -rf \
> +        "$bazelOut"/external/{*local_config_*,*local_jdk*,*remotejdk*,*remote_jdk*,*bazel_tools*,*sh_posix_config*,*.marker,rules_jvm_external~~maven~maven/*_argsfile}
> +    '';
> +
> +    hash =
> +      {
> +        x86_64-linux = "sha256-z+DmP98TkLzHuwo0k6jzJRDyxU/HeEib3t6iUwIZ3/Q=";
> +        aarch64-linux = "sha256-gmQljaxIyz+ULd27y9BA8QNhabgwWzHlVZjCLXH3qew=";

Bazel downloads platform dependent deps in the fetch phase. E.g. the bazel module that downloads the maven deps.
