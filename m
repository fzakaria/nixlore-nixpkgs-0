From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.42.0 -> 3.4.43.0, fix darwin build
Date: Mon, 30 Nov 2026 17:58:00 +0000
Message-ID: <595266.rc4743284657@nixpkgs.nixlore.dev>
In-Reply-To: <595266.patch.ddc7e200a555@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.patch.ddc7e200a555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4743284657
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -64,17 +75,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      runtimeLibraries =
> +        lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +          libglvnd
> +          libpulseaudio
> +          udev
> +          libx11
> +          libxcursor
> +          libxxf86vm

Surely `libglvnd` and `libpulseaudio` would still be needed on MacOS, right?
