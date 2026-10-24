From: "ScatteredCognition" <ScatteredCognition@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/config/fonts: Bengali fonts have rendering issues with default font packages
Date: Sat, 24 Oct 2026 16:54:46 +0000
Message-ID: <578274.c6386956962@nixpkgs.nixlore.dev>
In-Reply-To: <578274@nixpkgs.nixlore.dev>
References: <578274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578274#issuecomment-6386956962
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further conversation in Matrix with @K900  yielded the following:

1. Upstream noto-fonts repos doesn't ship with any `fontconfig` .conf files [android source repo](https://android.googlesource.com/platform/external/noto-fonts/+/refs/heads/main) [noto-fonts github repo](https://github.com/notofonts)

2. Distros ship `fontconfig` .conf files downstram, alongside/with the font packages
Debian: https://packages.debian.org/trixie/all/fonts-noto-core/filelist (check the accompanying .conf file)
Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/noto-fonts/ (Although this particular package doesn't cover all the Noto fonts)
Fedora: https://src.fedoraproject.org/rpms/google-noto-fonts/blob/rawhide/f/google-noto-fonts.spec (uses their own Lua code do dynamically generate the .conf files from what I can gather)

3. Filing issues upstream to either `fontconfig` or noto-fonts is unlikely to be fruitful.
https://github.com/notofonts/noto-docs/issues/28
https://bugs.freedesktop.org/show_bug.cgi?id=96693
10 year old open, unresolved issue threads don't give me hope

I will begin work on a PR for the .conf files to be included. (might take some time)
