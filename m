From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 07:04:57 +0000
Message-ID: <574874.rc4434714314@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4434714314
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,68 +70,144 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          addDriverRunpath.driverLink
> +          libGL
> +          libpulseaudio
> +          # Uncomment when CEF enables its Speech Dispatcher backend for local
> +          # Web Speech voices; a configured Speech Dispatcher service is also required.
> +          # speechd-minimal

1. Why does this need to be here?
2. How do we know when CEF does enable this? is there an issue we can follow?

Else, it may be best to just remove this comment. Arguably, it's the users' job to setup Speech Dispatcher in their systems.
