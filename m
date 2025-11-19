From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:38:15 +0000
Message-ID: <463237.rc2543151396@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543113524@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543113524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543151396
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  additionalPrograms ? [ ],
> +  controllerSupport ? stdenv.hostPlatform.isLinux,
> +  gamemodeSupport ? stdenv.hostPlatform.isLinux,
> +  jdks ? [
> +    jdk21
> +    jdk17
> +    jdk8
> +  ],

Hello,

Thank you for the question regarding the inclusion of multiple JDKs.

The reason for defining multiple JDK versions (JDK 8, 17, and 21) is not for the launcher's build process, but to support the different versions of Minecraft that the launcher is designed to run.

The Project-Tick Launcher (ProjT-Launcher) needs these three versions because:

    JDK 8: Required for running older Minecraft versions (e.g., 1.16.5 and below).

    JDK 17: Required for most modern Minecraft versions (e.g., 1.17 to 1.20.x).

    JDK 21: Required for the newest Minecraft versions (e.g., 1.20.5 and later).

However, I understand that listing them all as strict buildInputs is incorrect and causes unnecessary closure bloat, as the launcher itself only builds with JDK 17.

I will update the package to:

    Keep only jdk17 in the nativeBuildInputs for the launcher's compilation.

    Use a separate mechanism (such as the passthru attribute or a dedicated launcher configuration) to allow the runtime dependencies (JDK 8, 17, 21) to be available to the final wrapper/user, but not part of the initial derivation's build closure.

This ensures that the build is minimal while still providing the necessary runtime flexibility for Minecraft players.

Thank you for the precise feedback.
