From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 05:19:46 +0000
Message-ID: <513593.rc3143022433@nixpkgs.nixlore.dev>
In-Reply-To: <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
References: <513593@nixpkgs.nixlore.dev> <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513593#discussion_r3143022433
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -206,6 +207,15 @@ stdenv.mkDerivation (finalAttrs: {
>        Hello Minecraft! Launcher (HMCL) is a free, open-source, and cross-platform Minecraft launcher.
>        It provides comprehensive support for managing multiple game versions and mod loaders,
>        including Forge, NeoForge, Fabric, Quilt, LiteLoader, and OptiFine.
> +
> +      Starting with Minecraft 26.1, Wayland support can be enabled
> +      by adding the JDK arguments -DMC_DEBUG_ENABLED and
> +      -DMC_DEBUG_PREFER_WAYLAND. If needed, configure them in
> +      HMCL -> Advanced Settings -> JVM Options -> JVM Arguments.

These are JVM system properties / JVM arguments, not “JDK arguments”. Consider updating the wording to avoid confusion for users configuring HMCL’s JVM options.
```suggestion
      by adding the JVM system properties -DMC_DEBUG_ENABLED and
      -DMC_DEBUG_PREFER_WAYLAND as JVM arguments. If needed,
      configure them in HMCL -> Advanced Settings -> JVM Options ->
      JVM Arguments.
```
