From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Wed, 05 Nov 2025 03:29:02 +0000
Message-ID: <453372.c3489090434@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3489090434
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try again with *both* `CPPFLAGS` and `CFLAGS` set to `"-mllvm -aarch64-enable-copy-propagation=false"`? That's what I put in my `mozconfig` file.

I'm now rebuilding with only `CFLAGS` set. But though the build hasn't finished, output from my debug logging patch (third of three patches [here](https://bugzilla.mozilla.org/show_bug.cgi?id=1995582#c20)) shows that copy propagation is happening, and that the build will crash when it finishes.

Once the build finishes I'll do another with only `CPPFLAGS` set.
