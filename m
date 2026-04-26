From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 05:19:46 +0000
Message-ID: <513593.rc3143022445@nixpkgs.nixlore.dev>
In-Reply-To: <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
References: <513593@nixpkgs.nixlore.dev> <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513593#discussion_r3143022445
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -21,7 +21,7 @@
>    },
>    minecraftJdks ? [
>      hmclJdk
> -    jdk17
> +    jdk25
>    ],

The default `minecraftJdks` list no longer includes a Java 17 runtime (it was previously provided via `jdk17`). Many Minecraft versions still require Java 17, so removing it from the PATH that HMCL sees can be a regression (users may be unable to select/run older versions unless HMCL downloads its own runtime). Consider keeping `jdk17` in `minecraftJdks` (and the function args) alongside `jdk25`, similar to other launcher packages (e.g. prismlauncher/modrinth-app) that expose multiple JDKs.
