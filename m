From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmcl: init at 0.5.1
Date: Tue, 22 Sep 2026 21:46:00 +0000
Message-ID: <565655.rc4076841854@nixpkgs.nixlore.dev>
In-Reply-To: <565655.patch.0220c2647751@nixpkgs.nixlore.dev>
References: <565655@nixpkgs.nixlore.dev> <565655.patch.0220c2647751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565655#discussion_r4076841854
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmcl/package.nix b/pkgs/by-name/rm/rmcl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  vulkan-loader,
> +  wayland,
> +  xrandr,
> +
> +  # `javac`/`jar` build the embedded shim jar; `java` launches Minecraft.
> +  # rmcl resolves the JVM at runtime from JAVA_HOME, then `java` on PATH, and
> +  # instances may override it per-instance via `java-path` in rmcl's config.
> +  javaJdk ? jdk25,

Could we bundle multiple JDKs here, similar to the other Minecraft launchers in nixpkgs?

rmcl reads `javaVersion.majorVersion` from the Minecraft launch profile and checks the selected JVM against that requirement. With the current wrapper, however, JDK 25 is the only bundled JVM and is added to `PATH` first, so it becomes the default for all instances unless `JAVA_HOME` or `java_path` overrides it.

Prism Launcher, for example, bundles multiple JDKs and exposes them through `PRISMLAUNCHER_JAVA_PATHS`. Is restricting the wrapped package to JDK 25 intentional?
