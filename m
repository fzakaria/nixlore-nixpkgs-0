From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sat, 17 Oct 2026 13:55:13 +0000
Message-ID: <574874.c6234724828@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#issuecomment-6234724828
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Readest's WebKitGTK build had TTS/audio problems in my setup.
> 
> Could you please share more details about this and ideally provide instructions to reproduce it?
> 
> Switching to CEF seems pretty involved and I personally would rather we avoid it if we can, especially if upstream can fix the TTS issue, thus benefiting all users.

Thanks for reviewing! On my NixOS unstable system (26.11, x86_64), running Niri on Wayland with DankMaterialShell, PipeWire 1.6.9 (including pipewire-pulse) and WirePlumber 0.5.18, Readest's WebKitGTK build produced no TTS audio through Bluetooth headphones. Playback through the built-in speakers worked. Switching to CEF resolved this.

I haven't debugged the underlying cause further. Since upstream no longer targets WebKitGTK for Linux production builds and has started removing its compatibility workarounds, I don't think spending time debugging and fixing that configuration is worthwhile. I'd rather focus on testing the CEF backend upstream now ships:

[#6074](https://github.com/readest/readest/pull/6074) switches official Linux builds to CEF.

[#6083](https://github.com/readest/readest/pull/6083) does the same for upstream's own Nix package.

[#6218](https://github.com/readest/readest/pull/6218) removes WebKitGTK-specific workarounds and makes production code assume Linux uses CEF, for example by enabling canvas filters for Linux and selecting Chromium-specific file reads based on the OS.

These changes don't prove that our current build has major compatibility failures. However, as upstream increasingly relies on Chromium behavior, further incompatibilities become more likely. Staying with WebKitGTK would leave us responsible for checking that combination and potentially maintaining our own compatibility patches.

Upstream has already switched its Linux packages, including deb, rpm, AppImage, Flatpak and its own Nix package, to CEF. The [Cargo.toml comments](https://github.com/readest/readest/blob/v0.12.16/apps/readest-app/src-tauri/Cargo.toml#L17-L22) explicitly state that “every Linux build that ships runs on CEF” and that WebKitGTK is retained only for the WebDriver test harness.

I know that this is a substantial packaging change that needs thorough testing, but I think we need to follow upstream's transition.
