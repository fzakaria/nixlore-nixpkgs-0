From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 22:00:41 +0000
Message-ID: <453372.c3445054445@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445054445
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some kind of buffer overflow. This might be an Apple bug, ultimately.

I can now also reproduce these crashes, though only with an ARM64 build (made on a macOS 26.0.1 [UTM](https://github.com/utmapp/UTM) VM). I don't crash with Nix package of Firefox 144 made on a macOS 15.7.1 VMware Intel VM. This isn't too surprising. It matches what we see in the crash reports for https://bugzilla.mozilla.org/show_bug.cgi?id=1995582, which are all for ARM64 builds.

Is there a way to "package" a Nix package, so it can be run anywhere, even outside a Nix environment?
