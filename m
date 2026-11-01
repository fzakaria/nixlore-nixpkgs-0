From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 15:20:11 +0000
Message-ID: <574874.rc4436206966@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4434714314@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4434714314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4436206966
X-GitHub-Login: Kasifrasi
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

My reasoning was that local Web Speech voices weren’t working even though Speech Dispatcher was already enabled on my system. After testing, I found that CEF also needs --enable-speech-dispatcher and access to speechd-minimal. For whatever reason, this wasn’t enabled in Readest, so configuring the service alone wasn’t enough.

I'll remove it and keep it in mind. This is probably more an issue for upstream itself...
