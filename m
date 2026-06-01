From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 02:47:20 +0000
Message-ID: <487711.c4589166861@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4589166861
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally, electron-builder copies everything from electronDist to the output directory and then renames the electron binary to something else. (The renaming is what sets isPackaged btw).

Using this binary is the intended way to run packaged apps.
Most non-distro managed electron apps just publish this (as an AppImage or .deb archive)

Now, in nixpkgs if we wanted to do it the "intended way" we'd have to re-wrap the binary with the necessary wrapper args found in electron/wrapper.nix, since the copied electron binary was the unwrapped binary.

I have still not ruled out this solution, because even though it does incur an extra storage cost, it leads to no wrong assumptions inside the package.
I believe there's at least one package that is built from source that does this.

I will take a look at what other repos are doing. I know some distros also do what we do and wrap the .asar file with the original binary. I'm guessing they also have the same issues as us so we might learn things from them.

Anyways, I'll continue looking around tomorrow.
