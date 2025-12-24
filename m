From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 21:22:22 +0000
Message-ID: <470774.rc2646267215@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2646267215
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -300,7 +291,7 @@ stdenvNoCC.mkDerivation rec {
>        -Dintellij.build.skip.build.steps=mac_artifacts,mac_dmg,mac_sit,windows_exe_installer,windows_sign,repair_utility_bundle_step,sources_archive \
>        -Dintellij.build.unix.snaps=false \
>        --java-argfile-target=java_argfile \
> -      /build/source \
> +      $PWD \

When passing a variable as an argument to a shell command, we should quote it to prevent it being split into multiple arguments if it contains whitespace.

In this case, it's probably safe to assume `$PWD` has no whitespace. But as a general best practice, always quote variable expansion unless you know what you're doing.

```suggestion
      "$PWD" \
```
