From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: 1.19.24 -> 1.19.28
Date: Tue, 29 Sep 2026 16:22:35 +0000
Message-ID: <568190.rc4135805094@nixpkgs.nixlore.dev>
In-Reply-To: <568190.rc4132409076@nixpkgs.nixlore.dev>
References: <568190@nixpkgs.nixlore.dev> <568190.rc4132409076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568190#discussion_r4135805094
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -38,31 +59,32 @@ in
> [...]
>          "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
>    };
>  
> +  strictDeps = true;
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/wesnothd${suffix}";

Okay, I did some more testing on aarch64-darwin by removing versionCheckProgram, and as before, the build failed for the devel version during versionCheckPhase:

```
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-1433-236629710/ in /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28...
gzipping man pages under /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/share/man/
patching script interpreter paths in /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28
stripping (with command strip and flags -S) in /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/bin /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/Applications
making symlink relative: /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/bin/wesnothd-devel
fixupPhase completed in 1 minutes 25 seconds
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.19.28 in the output of the command /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/bin/wesnoth-devel --version

Did not find version 1.19.28 in the output of the command /nix/store/f8mny284isn0355iiw2a8i123b95ah2b-wesnoth-devel-1.19.28/bin/wesnoth-devel --help
```

During versionCheckPhase using mainProgram, I briefly see a "Verifying [Application]" message from macOS before the build fails. Any ideas? I think using the server binary is a good compromise for now, but I'd prefer to use mainProgram if we can figure out what's happening.
