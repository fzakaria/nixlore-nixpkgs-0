From: "ScatteredCognition" <ScatteredCognition@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/config/fonts: Bengali fonts have rendering issues with default font packages
Date: Sat, 24 Oct 2026 11:11:13 +0000
Message-ID: <578274.c6383496295@nixpkgs.nixlore.dev>
In-Reply-To: <578274@nixpkgs.nixlore.dev>
References: <578274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578274#issuecomment-6383496295
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it further, [65-nonlatin.conf](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/b25ffeabd15b76f86c0c6736f6df2f1b89858010/conf.d/65-nonlatin.conf) from upstream fontconfig declares font fallbacks in addition to the `69-unifont.conf` file.

However, if I understand it correctly, as alot of those fonts are not installed when using `fonts.enableDefaultPackages = true;`, it then falls back to using `69-unifont.conf` as a last resort, which matches GNU Freefonts.
