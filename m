From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Thu, 26 Feb 2026 17:24:42 +0000
Message-ID: <492023.rc2860347803@nixpkgs.nixlore.dev>
In-Reply-To: <492023.rc2860337688@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev> <492023.rc2860337688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023#discussion_r2860347803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -699,6 +699,15 @@ in
>        environment = {
>          CONFIG_FILE = "/run/frigate/frigate.yml";
>          HOME = "/var/lib/frigate";
> +        # Extract libavformat version in the same way Docker scripts in frigate directory do. This
> +        # environment variable changes the flags given to `ffmpeg` improving compatibility.
> +        LIBAVFORMAT_VERSION_MAJOR = lib.strings.trim (
> +          builtins.readFile (

Hrm, I saw this during review but dismissed it because it's in the module. But it might prevent the NixOS test from being built on hydra.

```
┃        error: cannot build '/nix/store/biyfcc9nzswi8s8jxil1mbnpr6b5dhys-libavformat-major-version.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
┃ 
┃        note: trace involved the following derivations:
┃        derivation 'vm-test-run-frigate'
┃        derivation 'nixos-test-driver-frigate'
┃        derivation 'nixos-vm'
┃        derivation 'nixos-system-machine-test'
┃        derivation 'etc'
┃        derivation 'system-units'
┃        derivation 'unit-frigate.service'
```
