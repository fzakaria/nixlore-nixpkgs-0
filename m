From: "kpine" <kpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Wed, 18 Nov 2026 18:03:11 +0000
Message-ID: <588469.c6987114286@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-6987114286
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly I rewrote my [branch](https://github.com/kpine/nixpkgs/tree/scantpaper-updates) history and added the assisted-by trailer to the applicable commits, hopefully that is enough to comply. However, most of the changes are trivial and I don't care about preserving attribution so if there's anything you want to add here and want to implement it yourself, I'm perfectly fine with that. I also agree with your comments. Regarding those:

- pillow: this is pulled in indirectly by `img2pdf` and `ocrmypdf` so omitting it doesn't affect anything. It should probably be added upstream since it has many instances of `from PIL ...` direct imports. I moved this to a separate commit.
- translations: Installing the translation files is expected to be done by the packager, at least currently. Maybe upstream could provide a better way to add a custom locale directory (the existing `--locale` command line argument doesn't seem to be enough).
- Missing icons: these could probably be solved by including them in the build, but maybe that defeats the purpose of using the symbolic names in the first place. The problem is that since this is a GTK4 app, the Adwaita theme is expected. The last-resort fallback theme `hicolor` doesn't include these icons. I think the wrapper change was inspired by some other packages in this repo, although for some reason they use `--prefix` instead. Good question for upstream.
- DE locale tests: Yes, the test infrastructure is probing whether the DE locale is installed, and skipping if not, for example: https://github.com/carygravel/scantpaper/blob/b9415b4b14c1765f6f2966f45ce15c213da068dd/src/scantpaper/conftest.py#L100-L123. I can guess a motivation: there's no reason to force developers to install DE locale on their system to make general changes, so make it optional. I was initially going to drop the change, personally I don't care about DE locales, but I was reading https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages and it says "Tests should only be disabled if they don’t agree with nix (e.g. external dependencies, network access, flakey tests), however, as many tests should be enabled as possible. Failing tests can still be a good indication that the package is not in a valid state.", so I thought they where worth keeping. There aren't examples of this _exact_ implementation in existing nixpkgs. Another thing to note, upstream main changes how translations are installed, so probably hold this off for now.
