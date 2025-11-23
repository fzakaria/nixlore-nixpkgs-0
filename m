From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: 4.3.2 -> 4.4.10
Date: Sun, 23 Nov 2025 12:38:54 +0000
Message-ID: <464235.c3567913479@nixpkgs.nixlore.dev>
In-Reply-To: <464235@nixpkgs.nixlore.dev>
References: <464235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464235#issuecomment-3567913479
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could try switching to to the gradle builder

I gave it a quick shot, but sadly aarch64-linux seems extra tricky to bring this up on since there are no official aarch64 builds of kotline native:

```
$ nix build .#processing.mitmCache.updateScript --impure -L
$ ./result
...
FAILURE: Build completed with 2 failures.

1: Task failed with an exception.
-----------
* Where:
Initialization script '/nix/store/wdw15x3256w3gv7jkjmaz211q3344xvc-init-deps.gradle' line: 5

* What went wrong:
Execution failed for task ':core:nixDownloadDeps'.
> Could not resolve all files for configuration ':core:kotlinNativeBundleConfiguration'.
   > Failed to transform kotlin-native-prebuilt-2.0.20-linux-aarch64.tar.gz (org.jetbrains.kotlin:kotlin-native-prebuilt:2.0.20) to match attributes {artifactType=tar.gz, kotlin.native.bundle.type=DIRECTORY, org.gradle.status=release}.
      > Could not find kotlin-native-prebuilt-2.0.20-linux-aarch64.tar.gz (org.jetbrains.kotlin:kotlin-native-prebuilt:2.0.20).
        Searched in the following locations:
            https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-native-prebuilt/2.0.20/kotlin-native-prebuilt-2.0.20-linux-aarch64.tar.gz
```
