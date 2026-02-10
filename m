From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 10 Feb 2026 00:02:55 +0000
Message-ID: <488508.rc2785124768@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2784945111@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2784945111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2785124768
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -239,7 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./0001-Start-device-units-for-uninitialised-encrypted-devic.patch
>      ./0003-Fix-NixOS-containers.patch
> -    ./0004-Add-some-NixOS-specific-unit-directories.patch

Well, if you just install a package with a `$out/lib/systemd/system/foo.service` file, then that ends up in the profile:
```
$ nix-env -i -E '_: (import <nixpkgs> {}).writeTextDir "lib/systemd/system/x.service" "foo"' -p $(pwd)/profile
$ nix-env -i -E '_: (import <nixpkgs> {}).writeTextDir "lib/systemd/system/y.service" "bar"' -p $(pwd)/profile
$ find ./profile/ -name '*.service'
./profile/lib/systemd/system/x.service
./profile/lib/systemd/system/y.service
```
So any packages installed into the `/nix/var/nix/profiles/default` profile naturally had their packaged units added to the systemd unit search path. I think that's a substantial breaking change.
