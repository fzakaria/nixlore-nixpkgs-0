From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: add each phase to pre*Hook if they have been defined
Date: Mon, 27 Apr 2026 14:11:32 +0000
Message-ID: <514028.rc3147910878@nixpkgs.nixlore.dev>
In-Reply-To: <514028.patch.d768f1b97e32@nixpkgs.nixlore.dev>
References: <514028@nixpkgs.nixlore.dev> <514028.patch.d768f1b97e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514028#discussion_r3147910878
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -98,21 +108,44 @@ function zigInstallPhase {
> [...]
>  
> -if [ -z "${dontUseZigConfigure-}" ] && [ -z "${configurePhase-}" ]; then
> -  configurePhase=zigConfigurePhase
> +if [ -z "${dontUseZigConfigure-}" ]; then
> +    if [ -z "${configurePhase-}" ]; then
> +        configurePhase=zigConfigurePhase
> +    else
> +        preConfigureHooks+=(zigConfigureHook)

Do any other build system setup hooks work this way?
