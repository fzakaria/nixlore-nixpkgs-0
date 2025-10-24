From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 21:52:56 +0000
Message-ID: <453372.c3445039111@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445039111
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm now suspicious of our build toolchain ("is the assembler code even correct?"), I checked if running `firefox-unwrapped` built for `x86_64-darwin` on my ARM MacOS will work: `nix build --file . firefox-unwrapped -L --argstr system x86_64-darwin` (The binary is executed through Rosetta virtualization subsystem.)

Funnily enough, it doesn't crash... :)
