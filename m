From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Mon, 17 Aug 2026 16:33:28 +0000
Message-ID: <528976.c5317737432@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-5317737432
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error with this, after rebasing and testing on a project with flutter 3.47.0.

```
AAPT2 aapt2-8.13.0-13719691-linux Daemon #0: Unexpected error output: Could not start dynamically linked executable: /home/quadradical/.gradle/caches/8.14.3/transforms/3c08fddb181f98d972af1c5affe6ffa8/transformed/aapt2-8.13.0-13719691-linux/aapt2
AAPT2 aapt2-8.13.0-13719691-linux Daemon #0: Unexpected error output: NixOS cannot run dynamically linked executables intended for generic
AAPT2 aapt2-8.13.0-13719691-linux Daemon #0: Unexpected error output: linux environments out of the box. For more information, see:
AAPT2 aapt2-8.13.0-13719691-linux Daemon #0: Unexpected error output: https://nix.dev/permalink/stub-ld
AAPT2 aapt2-8.13.0-13719691-linux Daemon #1: Unexpected error output: Could not start dynamically linked executable: /home/quadradical/.gradle/caches/8.14.3/transforms/3c08fddb181f98d972af1c5affe6ffa8/transformed/aapt2-8.13.0-13719691-linux/aapt2
AAPT2 aapt2-8.13.0-13719691-linux Daemon #1: Unexpected error output: NixOS cannot run dynamically linked executables intended for generic
AAPT2 aapt2-8.13.0-13719691-linux Daemon #1: Unexpected error output: linux environments out of the box. For more information, see:
AAPT2 aapt2-8.13.0-13719691-linux Daemon #1: Unexpected error output: https://nix.dev/permalink/stub-ld

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:processDebugResources'.
> Could not resolve all files for configuration ':app:debugRuntimeClasspath'.
   > Failed to transform appcompat-1.5.0.aar (androidx.appcompat:appcompat:1.5.0) to match attributes {artifactType=android-compiled-dependencies-resources, org.gradle.category=library, org.gradle.dependency.bundling=external, org.gradle.libraryelements=aar, org.gradle.status=release, org.gradle.usage=java-runtime}.
      > Execution failed for AarResourcesCompilerTransform: /home/quadradical/.gradle/caches/8.14.3/transforms/f8223932eb76f6445d4c3f7b6999f5f9/transformed/appcompat-1.5.0.
         > AAPT2 aapt2-8.13.0-13719691-linux Daemon #0: Daemon startup failed
           This should not happen under normal circumstances, please file an issue if it does.
   > Failed to transform core-1.18.0.aar (androidx.core:core:1.18.0) to match attributes {artifactType=android-compiled-dependencies-resources, org.gradle.category=library, org.gradle.dependency.bundling=external, org.gradle.libraryelements=aar, org.gradle.status=release, org.gradle.usage=java-runtime}.
      > Execution failed for AarResourcesCompilerTransform: /home/quadradical/.gradle/caches/8.14.3/transforms/245368edc7b55ef8df789b52279b8fd0/transformed/core-1.18.0.
         > AAPT2 aapt2-8.13.0-13719691-linux Daemon #1: Daemon startup failed
           This should not happen under normal circumstances, please file an issue if it does.
```

If I use the old fix it works: `GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${TOOLS}/aapt2";`, where `TOOLS` is from the Android SDK.
