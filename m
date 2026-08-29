From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: create macOS .app bundle
Date: Sat, 29 Aug 2026 22:23:51 +0000
Message-ID: <557789.rc3887835732@nixpkgs.nixlore.dev>
In-Reply-To: <557789.patch.c9c187a82509@nixpkgs.nixlore.dev>
References: <557789@nixpkgs.nixlore.dev> <557789.patch.c9c187a82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557789#discussion_r3887835732
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -82,22 +83,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    CFBundleInfoDictionaryVersion = "6.0";
> +    CFBundleName = "Pandora Launcher";
> +    CFBundlePackageType = "APPL";
> +    CFBundleShortVersionString = finalAttrs.version;
> +    CFBundleVersion = finalAttrs.version;
> +    NSHighResolutionCapable = true;
> +    NSMicrophoneUsageDescription = "A Minecraft mod wants to access your microphone.";
> +  };

Haven't seen a snippet like this before, is it needed? FWIW upstream also has an [`Info.plist`](https://github.com/Moulberry/PandoraLauncher/blob/master/package/mac/Info.plist)

Also upstream has a [build script](https://github.com/moulberry/PandoraLauncher/blob/master/scripts/build_mac.sh) that uses `cargo-packager`, which could be useful in avoiding hand-crafting the appbundle (I don't have a mac and I haven't built any software for it except with `electron-builder` so excuse my ignorance if I'm wrong)
