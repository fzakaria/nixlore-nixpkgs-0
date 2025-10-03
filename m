From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Fri, 03 Oct 2025 15:02:05 +0000
Message-ID: <448078.rc2402293506@nixpkgs.nixlore.dev>
In-Reply-To: <448078.rc2400099694@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev> <448078.rc2400099694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#discussion_r2402293506
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>      cp -r usr/share $out/share
>      substitute usr/share/applications/com.bitwig.BitwigStudio.desktop \
>        $out/share/applications/com.bitwig.BitwigStudio.desktop \
> -      --replace /usr/bin/bitwig-studio $out/bin/bitwig-studio
> +      --replace-fail bitwig-studio $out/bin/bitwig-studio

Bitwig Desktop file after substitution:

[Desktop Entry]
Version=1.5
Type=Application
Name=Bitwig Studio
GenericName=Digital Audio Workstation
NoDisplay=false
Comment=Modern music production and performance
Icon=com.bitwig.BitwigStudio
DBusActivatable=false
**`Exec=/nix/store/0m8vyh6azk68yksvsr51ivk8xgn14b49-bitwig-studio-4.4.10/bin/bitwig-studio`**
Terminal=false
MimeType=application/bitwig-clip;application/bitwig-device;application/bitwig-package;application/bitwig-preset;application/bitwig-project;application/bitwig-scene;application/bitwig-template;application/bitwig-extension;application/bitwig-remote-controls;application/bitwig-module;application/bitwig-modulator
Categories=AudioVideo;Music;Audio;Sequencer;Midi;Mixer;Player;Recorder
Keywords=daw;bitwig;audio;midi
StartupNotify=true
StartupWMClass=com.bitwig.BitwigStudio
