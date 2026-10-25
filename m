From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts, nixos/fontconfig: add fontconfig configuration files
Date: Sun, 25 Oct 2026 16:10:08 +0000
Message-ID: <578451.c6399970810@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451#issuecomment-6399970810
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those fontconfig files are apparently copied from Fedora. Instead of doing that, we can simply take the Fedora package sources and do something like `echo '%{notobuild_fcconf}' | rpmspec --define "_sourcedir ." --define "autorelease 1" --shell | bash`, which will generate the config files in-place.
