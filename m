From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Thu, 06 Nov 2025 05:45:36 +0000
Message-ID: <449037.rc2497548449@nixpkgs.nixlore.dev>
In-Reply-To: <449037.rc2466844830@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.rc2466844830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2497548449
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -203,12 +206,36 @@ let
> [...]
> +
> +          # Just use the existing gradle wrapper (usually called `gradlew`).
> +          mkdir -p $out/bin
> +          cp bin/gradle $out/bin
> +          patchShebangs --host $out/bin/gradle
> +
> +          # Use the path where we installed Gradle, and delete
> +          # the default memory setting to preserve compatibility with prior nixpkgs versions

@britter I wonder if we should actually remove those on second thought, see https://github.com/gradle/gradle/issues/16110.

> When using the --no-daemon flag, my expectation is that if no JVM settings are defined e.g. (org.gradle.jvmargs), no JVM will be forked i.e. GradleMain will start rather than GradleDaemon.

> The gradlew script contains DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'. The existence of this causes Gradle to fork a JVM, unless the script is edited to remove those default settings.

Notably, we do this in the Gradle setup hook:

`pkgs/development/tools/build-managers/gradle/setup-hook.sh:    gradleFlagsArray+=(--no-daemon --console plain --init-script "${gradleInitScript:-@init_script@}")`

And the previous wrapper did `--add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"` which would be the same behavior.

I wonder if it's actually worth deviating on this in nixpkgs to fix Gradle #16110. It would also retain backwards compatibility, which is how we use it in nixpkgs anyway and seemingly what many users of Gradle expect!
