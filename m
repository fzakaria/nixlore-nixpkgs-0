From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 23:29:56 +0000
Message-ID: <458083.rc2748381368@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2746112511@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2746112511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2748381368
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,234 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      wrapGAppsHook3
> +    alsa-lib
> +    jack2
> +    libpulseaudio
> +    suil
> +    qt5.qtbase

for this; it doesn't build without qtbase:
```

       > [INFO] tuxguitar-synth-lv2-linux 9.99-SNAPSHOT ............ FAILURE [  2.512 s]
       > [INFO] tuxguitar-linux-swt 9.99-SNAPSHOT .................. SKIPPED
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  12.764 s
       > [INFO] Finished at: 2026-01-30T23:28:26Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal org.apache.maven.plugins:maven-antrun-plugin:1.7:run (compile-native-ui) on project tuxguitar-synth-lv2-linux: An Ant BuildException has occured: exec returned: 2
       > [ERROR] around Ant part ...<exec failonerror="true" dir="../../..//TuxGuitar-synth-lv2/src/main/cxx/" executable="make">... @ 4:96 in /build/source/desktop/build-scripts/native-modules/tuxguitar-synth-lv2-linux/target/antrun/build-compile-native-ui.xml
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
       > [ERROR]
       > [ERROR] After correcting the problems, you can resume the build with the command
       > [ERROR]   mvn <args> -rf :tuxguitar-synth-lv2-linux
       > 
```
