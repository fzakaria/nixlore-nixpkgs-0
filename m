From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 21:08:15 +0000
Message-ID: <543078.r5159105159@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#pullrequestreview-5159105159
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for continuing to work on this!

I started reading through this commit-by-commit, but my eyes started to glaze over on commit "nixos/testing: describe machine display targets". I believe my comments up to that point are mostly nits.

I'm sorry for not giving this feedback 2 months ago, but I'm bothered by the asymmetry between QEMU and nspawn: QEMU emulates a display (and soundcard and keyboard), and therefore doesn't know or care about the difference between X11/wayland. I was hoping this wouldn't be too bad because the details would be hidden behind the `_managed_screenshot` method, but the more I read of this PR, the more I see the details leaking out (such as updating tests to use xdotool for keypresses, reconfiguring tests to use pulseaudio instead of alsa, and all the configuration around display backends). Did you investigate an alternative approach that feels more like emulating hardware?

Once you've convinced me the approach you're taking here is the right one, I'll finish reading the commits (starting with "nixos/testing: describe machine display targets").
